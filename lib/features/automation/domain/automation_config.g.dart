// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'automation_config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WateringScheduleImpl _$$WateringScheduleImplFromJson(
        Map<String, dynamic> json) =>
    _$WateringScheduleImpl(
      id: json['id'] as String,
      hour: (json['hour'] as num).toInt(),
      minute: (json['minute'] as num).toInt(),
      weekdays: (json['weekdays'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
      durationMinutes: (json['durationMinutes'] as num).toInt(),
      enabled: json['enabled'] as bool,
    );

Map<String, dynamic> _$$WateringScheduleImplToJson(
        _$WateringScheduleImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'hour': instance.hour,
      'minute': instance.minute,
      'weekdays': instance.weekdays,
      'durationMinutes': instance.durationMinutes,
      'enabled': instance.enabled,
    };

_$SensorCalibrationImpl _$$SensorCalibrationImplFromJson(
        Map<String, dynamic> json) =>
    _$SensorCalibrationImpl(
      dryAdc: (json['dryAdc'] as num).toInt(),
      wetAdc: (json['wetAdc'] as num).toInt(),
      calibratedAt: json['calibratedAt'] == null
          ? null
          : DateTime.parse(json['calibratedAt'] as String),
    );

Map<String, dynamic> _$$SensorCalibrationImplToJson(
        _$SensorCalibrationImpl instance) =>
    <String, dynamic>{
      'dryAdc': instance.dryAdc,
      'wetAdc': instance.wetAdc,
      'calibratedAt': instance.calibratedAt?.toIso8601String(),
    };

_$AutomationConfigImpl _$$AutomationConfigImplFromJson(
        Map<String, dynamic> json) =>
    _$AutomationConfigImpl(
      deviceId: json['deviceId'] as String,
      startThreshold: (json['startThreshold'] as num).toInt(),
      stopThreshold: (json['stopThreshold'] as num).toInt(),
      maxPumpRuntimeMinutes: (json['maxPumpRuntimeMinutes'] as num).toInt(),
      schedules: (json['schedules'] as List<dynamic>)
          .map((e) => WateringSchedule.fromJson(e as Map<String, dynamic>))
          .toList(),
      calibration: SensorCalibration.fromJson(
          json['calibration'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$AutomationConfigImplToJson(
        _$AutomationConfigImpl instance) =>
    <String, dynamic>{
      'deviceId': instance.deviceId,
      'startThreshold': instance.startThreshold,
      'stopThreshold': instance.stopThreshold,
      'maxPumpRuntimeMinutes': instance.maxPumpRuntimeMinutes,
      'schedules': instance.schedules,
      'calibration': instance.calibration,
    };
