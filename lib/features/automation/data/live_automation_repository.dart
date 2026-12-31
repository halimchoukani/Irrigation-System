import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/config/backend_config.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/services/firebase_rtdb_service.dart';
import '../../../core/services/mqtt_service.dart';
import '../domain/automation_config.dart';
import '../domain/automation_repository.dart';

class LiveAutomationRepository implements AutomationRepository {
  LiveAutomationRepository({
    required FirebaseRtdbService rtdb,
    required IrrigationMqttService mqtt,
  })  : _rtdb = rtdb,
        _mqtt = mqtt;

  final FirebaseRtdbService _rtdb;
  final IrrigationMqttService _mqtt;

  String _localKey(String deviceId) => 'verdant_automation_local_$deviceId';

  AutomationConfig _defaultConfig(String deviceId) {
    return AutomationConfig(
      deviceId: deviceId,
      startThreshold: AppConstants.defaultStartThreshold,
      stopThreshold: AppConstants.defaultStopThreshold,
      maxPumpRuntimeMinutes: AppConstants.defaultMaxPumpMinutes,
      schedules: const [],
      calibration: const SensorCalibration(
        dryAdc: 3200,
        wetAdc: 1200,
      ),
    );
  }

  Future<AutomationConfig> _loadLocal(String deviceId) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_localKey(deviceId));
    if (raw != null && raw.isNotEmpty) {
      try {
        return AutomationConfig.fromJson(
          jsonDecode(raw) as Map<String, dynamic>,
        );
      } catch (_) {}
    }
    return _defaultConfig(deviceId);
  }

  Future<void> _saveLocal(AutomationConfig config) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _localKey(config.deviceId),
      jsonEncode(config.toJson()),
    );
  }

  @override
  Future<AutomationConfig> fetchConfig(String deviceId) async {
    var config = await _loadLocal(deviceId);

    try {
      final remote = await _rtdb.getSettings(deviceId);
      if (remote != null) {
        final start = (remote['moisture_threshold'] as num?)?.toInt();
        final stop = (remote['moisture_stop'] as num?)?.toInt();
        final maxDuration = (remote['max_pump_duration'] as num?)?.toInt();
        config = config.copyWith(
          startThreshold: start ?? config.startThreshold,
          stopThreshold: stop ?? config.stopThreshold,
          maxPumpRuntimeMinutes: maxDuration ?? config.maxPumpRuntimeMinutes,
        );
        await _saveLocal(config);
      }
    } catch (_) {
      // Return locally cached config when RTDB is unreachable or uninitialized.
    }

    return config;
  }

  @override
  Future<AutomationConfig> saveConfig(AutomationConfig config) async {
    // Enforce the validation rules in docs/FIREBASE_STRUCTURE.md.
    final start = config.startThreshold.clamp(0, 99);
    final stop = config.stopThreshold.clamp(start + 1, 100);
    final maxDuration = config.maxPumpRuntimeMinutes.clamp(1, 300);

    final normalized = config.copyWith(
      startThreshold: start,
      stopThreshold: stop,
      maxPumpRuntimeMinutes: maxDuration,
    );

    await _saveLocal(normalized);

    final payload = <String, dynamic>{
      'moisture_threshold': start,
      'moisture_stop': stop,
      'max_pump_duration': maxDuration,
    };

    try {
      await _rtdb.saveSettings(normalized.deviceId, payload);
    } catch (_) {}

    try {
      await _mqtt.publishSettings(
        deviceId: normalized.deviceId,
        moistureThreshold: start,
        moistureStop: stop,
        maxPumpDuration: maxDuration,
      );
    } catch (_) {}

    return normalized;
  }

  @override
  Future<int> captureCalibrationAdc({required bool isDry}) async {
    final mqttTelemetry = _mqtt.latestTelemetryFor(BackendConfig.deviceId);
    if (mqttTelemetry?.soilRaw != null) {
      return mqttTelemetry!.soilRaw!;
    }
    try {
      final latest = await _rtdb.getLatest(BackendConfig.deviceId);
      final raw = latest?['soil_raw'];
      if (raw is num) {
        return raw.toInt();
      }
    } catch (_) {}

    return isDry ? 3200 : 1200;
  }
}
