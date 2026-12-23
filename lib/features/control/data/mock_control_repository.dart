import '../../../core/constants/app_constants.dart';
import '../../dashboard/data/mock_sensor_repository.dart';
import '../../dashboard/domain/sensor_reading.dart';
import '../domain/control_repository.dart';
import '../domain/pump_command.dart';

class MockControlRepository implements ControlRepository {
  MockControlRepository(this._sensorRepo);

  final MockSensorRepository _sensorRepo;
  final Map<String, PumpState> _states = {};

  PumpState _ensureState(String deviceId) {
    return _states.putIfAbsent(
      deviceId,
      () => PumpState(
        deviceId: deviceId,
        isOn: false,
        isPending: false,
        mode: deviceId == 'esp32_greenhouse_02'
            ? IrrigationMode.auto
            : IrrigationMode.manual,
        manualDurationMinutes: 10,
        maxRuntimeMinutes: AppConstants.defaultMaxPumpMinutes,
      ),
    );
  }

  @override
  Future<PumpState> fetchPumpState(String deviceId) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    return _ensureState(deviceId);
  }

  @override
  Future<PumpState> setPumpPower({
    required String deviceId,
    required bool turnOn,
    required int durationMinutes,
  }) async {
    await Future<void>.delayed(AppConstants.commandLatency);
    final next = _ensureState(deviceId).copyWith(
      isOn: turnOn,
      isPending: false,
      manualDurationMinutes: durationMinutes,
      startedAt: turnOn ? DateTime.now() : null,
    );
    _states[deviceId] = next;
    _sensorRepo.applyExternalControlState(deviceId: deviceId, pumpOn: turnOn);
    return next;
  }

  @override
  Future<PumpState> setMode({
    required String deviceId,
    required IrrigationMode mode,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    final current = _ensureState(deviceId);
    final next = current.copyWith(
      mode: mode,
      isPending: false,
      isOn: mode == IrrigationMode.auto ? false : current.isOn,
      startedAt: mode == IrrigationMode.auto ? null : current.startedAt,
    );
    _states[deviceId] = next;
    _sensorRepo.applyExternalControlState(
      deviceId: deviceId,
      mode: mode,
      pumpOn: next.isOn,
    );
    return next;
  }
}
