// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sensor_reading.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SensorReadingImpl _$$SensorReadingImplFromJson(Map<String, dynamic> json) =>
    _$SensorReadingImpl(
      deviceId: json['deviceId'] as String,
      moisturePercent: (json['moisturePercent'] as num).toDouble(),
      temperatureC: (json['temperatureC'] as num).toDouble(),
      humidityPercent: (json['humidityPercent'] as num).toDouble(),
      tankLevelPercent: (json['tankLevelPercent'] as num).toDouble(),
      pumpOn: json['pumpOn'] as bool,
      mode: $enumDecode(_$IrrigationModeEnumMap, json['mode']),
      timestamp: DateTime.parse(json['timestamp'] as String),
    );

Map<String, dynamic> _$$SensorReadingImplToJson(_$SensorReadingImpl instance) =>
    <String, dynamic>{
      'deviceId': instance.deviceId,
      'moisturePercent': instance.moisturePercent,
      'temperatureC': instance.temperatureC,
      'humidityPercent': instance.humidityPercent,
      'tankLevelPercent': instance.tankLevelPercent,
      'pumpOn': instance.pumpOn,
      'mode': _$IrrigationModeEnumMap[instance.mode]!,
      'timestamp': instance.timestamp.toIso8601String(),
    };

const _$IrrigationModeEnumMap = {
  IrrigationMode.auto: 'auto',
  IrrigationMode.manual: 'manual',
};
