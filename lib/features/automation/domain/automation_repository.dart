import 'automation_config.dart';

abstract interface class AutomationRepository {
  Future<AutomationConfig> fetchConfig(String deviceId);
  Future<AutomationConfig> saveConfig(AutomationConfig config);
  Future<int> captureCalibrationAdc({required bool isDry});
}
