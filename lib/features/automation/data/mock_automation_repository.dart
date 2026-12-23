import 'dart:math';
import '../domain/automation_config.dart';
import '../domain/automation_repository.dart';

class MockAutomationRepository implements AutomationRepository {
  final _random = Random(11);
  final Map<String, AutomationConfig> _configs = {};

  AutomationConfig _seedConfig(String deviceId) {
    return AutomationConfig(
      deviceId: deviceId,
      startThreshold: 35,
      stopThreshold: 68,
      maxPumpRuntimeMinutes: 15,
      calibration: SensorCalibration(
        dryAdc: 3180,
        wetAdc: 1420,
        calibratedAt: DateTime.now().subtract(const Duration(days: 5)),
      ),
      schedules: const [
        WateringSchedule(
          id: 'sch_01',
          hour: 6,
          minute: 30,
          weekdays: [1, 3, 5],
          durationMinutes: 10,
          enabled: true,
        ),
        WateringSchedule(
          id: 'sch_02',
          hour: 19,
          minute: 0,
          weekdays: [2, 4, 6],
          durationMinutes: 8,
          enabled: true,
        ),
        WateringSchedule(
          id: 'sch_03',
          hour: 12,
          minute: 15,
          weekdays: [7],
          durationMinutes: 6,
          enabled: false,
        ),
      ],
    );
  }

  @override
  Future<AutomationConfig> fetchConfig(String deviceId) async {
    await Future<void>.delayed(const Duration(milliseconds: 450));
    return _configs.putIfAbsent(deviceId, () => _seedConfig(deviceId));
  }

  @override
  Future<AutomationConfig> saveConfig(AutomationConfig config) async {
    await Future<void>.delayed(const Duration(milliseconds: 800));
    _configs[config.deviceId] = config;
    return config;
  }

  @override
  Future<int> captureCalibrationAdc({required bool isDry}) async {
    await Future<void>.delayed(const Duration(milliseconds: 700));
    return isDry
        ? 3120 + _random.nextInt(140)
        : 1360 + _random.nextInt(120);
  }
}
