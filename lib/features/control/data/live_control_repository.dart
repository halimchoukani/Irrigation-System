import '../../../core/constants/app_constants.dart';
import '../../../core/services/firebase_rtdb_service.dart';
import '../../../core/services/mqtt_service.dart';
import '../../dashboard/domain/sensor_reading.dart';
import '../domain/control_repository.dart';
import '../domain/pump_command.dart';

class LiveControlRepository implements ControlRepository {
  LiveControlRepository({
    required FirebaseRtdbService rtdb,
    required IrrigationMqttService mqtt,
  })  : _rtdb = rtdb,
        _mqtt = mqtt;

  final FirebaseRtdbService _rtdb;
  final IrrigationMqttService _mqtt;
  final Map<String, PumpState> _cachedStates = {};

  @override
  Future<PumpState> fetchPumpState(String deviceId) async {
    int maxRuntime = AppConstants.defaultMaxPumpMinutes;
    try {
      final settings = await _rtdb.getSettings(deviceId);
      if (settings != null && settings['max_pump_duration'] is num) {
        maxRuntime = (settings['max_pump_duration'] as num).toInt();
      }
    } catch (_) {}

    final mqttLatest = _mqtt.latestTelemetryFor(deviceId);
    if (mqttLatest != null) {
      final state = PumpState(
        deviceId: deviceId,
        isOn: mqttLatest.pumpRunning,
        isPending: false,
        mode: mqttLatest.irrigationMode == 'MANUAL'
            ? IrrigationMode.manual
            : IrrigationMode.auto,
        manualDurationMinutes:
            _cachedStates[deviceId]?.manualDurationMinutes ?? 10,
        maxRuntimeMinutes: maxRuntime,
        startedAt: mqttLatest.pumpRunning
            ? (_cachedStates[deviceId]?.startedAt ?? mqttLatest.timestamp)
            : null,
      );
      _cachedStates[deviceId] = state;
      return state;
    }

    try {
      final latest = await _rtdb.getLatest(deviceId);
      if (latest != null) {
        final isOn = latest['pump_running'] == true;
        final modeStr =
            (latest['irrigation_mode'] as String?)?.toUpperCase() ?? 'AUTO';
        final state = PumpState(
          deviceId: deviceId,
          isOn: isOn,
          isPending: false,
          mode: modeStr == 'MANUAL'
              ? IrrigationMode.manual
              : IrrigationMode.auto,
          manualDurationMinutes:
              _cachedStates[deviceId]?.manualDurationMinutes ?? 10,
          maxRuntimeMinutes: maxRuntime,
          startedAt: isOn ? DateTime.now() : null,
        );
        _cachedStates[deviceId] = state;
        return state;
      }
    } catch (_) {}

    return _cachedStates[deviceId] ??
        PumpState(
          deviceId: deviceId,
          isOn: false,
          isPending: false,
          mode: IrrigationMode.auto,
          manualDurationMinutes: 10,
          maxRuntimeMinutes: maxRuntime,
        );
  }

  @override
  Future<PumpState> setPumpPower({
    required String deviceId,
    required bool turnOn,
    required int durationMinutes,
  }) async {
    final current =
        _cachedStates[deviceId] ?? await fetchPumpState(deviceId);
    final action = turnOn ? 'PUMP_ON' : 'PUMP_OFF';

    final result = await _mqtt.sendCommand(
      deviceId: deviceId,
      action: action,
    );

    if (result == null) {
      // No command_result arrived before timeout; reconcile from RTDB or keep current.
      final reconciled = await fetchPumpState(deviceId);
      return reconciled.copyWith(
        isPending: false,
        manualDurationMinutes: durationMinutes,
      );
    }

    final next = current.copyWith(
      isOn: result.pumpRunning,
      isPending: false,
      mode: result.irrigationMode == 'MANUAL'
          ? IrrigationMode.manual
          : IrrigationMode.auto,
      manualDurationMinutes: durationMinutes,
      startedAt: result.pumpRunning ? result.timestamp : null,
    );
    _cachedStates[deviceId] = next;
    return next;
  }

  @override
  Future<PumpState> setMode({
    required String deviceId,
    required IrrigationMode mode,
  }) async {
    final current =
        _cachedStates[deviceId] ?? await fetchPumpState(deviceId);
    // Per MQTT_PROTOCOL.md: AUTO returns to automatic mode; PUMP_OFF switches
    // to MANUAL mode safely with the pump off.
    final action = mode == IrrigationMode.auto ? 'AUTO' : 'PUMP_OFF';

    final result = await _mqtt.sendCommand(
      deviceId: deviceId,
      action: action,
    );

    if (result == null) {
      final reconciled = await fetchPumpState(deviceId);
      return reconciled.copyWith(isPending: false);
    }

    final next = current.copyWith(
      isOn: result.pumpRunning,
      isPending: false,
      mode: result.irrigationMode == 'MANUAL'
          ? IrrigationMode.manual
          : IrrigationMode.auto,
      startedAt: result.pumpRunning ? result.timestamp : null,
    );
    _cachedStates[deviceId] = next;
    return next;
  }
}
