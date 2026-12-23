import 'package:freezed_annotation/freezed_annotation.dart';

part 'automation_config.freezed.dart';
part 'automation_config.g.dart';

@freezed
class WateringSchedule with _$WateringSchedule {
  const factory WateringSchedule({
    required String id,
    required int hour,
    required int minute,
    required List<int> weekdays, // 1 = Mon .. 7 = Sun
    required int durationMinutes,
    required bool enabled,
  }) = _WateringSchedule;

  factory WateringSchedule.fromJson(Map<String, dynamic> json) =>
      _$WateringScheduleFromJson(json);
}

@freezed
class SensorCalibration with _$SensorCalibration {
  const factory SensorCalibration({
    required int dryAdc,
    required int wetAdc,
    DateTime? calibratedAt,
  }) = _SensorCalibration;

  factory SensorCalibration.fromJson(Map<String, dynamic> json) =>
      _$SensorCalibrationFromJson(json);
}

@freezed
class AutomationConfig with _$AutomationConfig {
  const factory AutomationConfig({
    required String deviceId,
    required int startThreshold,
    required int stopThreshold,
    required int maxPumpRuntimeMinutes,
    required List<WateringSchedule> schedules,
    required SensorCalibration calibration,
  }) = _AutomationConfig;

  factory AutomationConfig.fromJson(Map<String, dynamic> json) =>
      _$AutomationConfigFromJson(json);
}
