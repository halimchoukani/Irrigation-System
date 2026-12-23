// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'history_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$HistoryPointImpl _$$HistoryPointImplFromJson(Map<String, dynamic> json) =>
    _$HistoryPointImpl(
      timestamp: DateTime.parse(json['timestamp'] as String),
      moisturePercent: (json['moisturePercent'] as num).toDouble(),
      temperatureC: (json['temperatureC'] as num).toDouble(),
      humidityPercent: (json['humidityPercent'] as num).toDouble(),
    );

Map<String, dynamic> _$$HistoryPointImplToJson(_$HistoryPointImpl instance) =>
    <String, dynamic>{
      'timestamp': instance.timestamp.toIso8601String(),
      'moisturePercent': instance.moisturePercent,
      'temperatureC': instance.temperatureC,
      'humidityPercent': instance.humidityPercent,
    };

_$PumpLogEntryImpl _$$PumpLogEntryImplFromJson(Map<String, dynamic> json) =>
    _$PumpLogEntryImpl(
      id: json['id'] as String,
      startedAt: DateTime.parse(json['startedAt'] as String),
      durationMinutes: (json['durationMinutes'] as num).toInt(),
      trigger: $enumDecode(_$PumpTriggerEnumMap, json['trigger']),
    );

Map<String, dynamic> _$$PumpLogEntryImplToJson(_$PumpLogEntryImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'startedAt': instance.startedAt.toIso8601String(),
      'durationMinutes': instance.durationMinutes,
      'trigger': _$PumpTriggerEnumMap[instance.trigger]!,
    };

const _$PumpTriggerEnumMap = {
  PumpTrigger.auto: 'auto',
  PumpTrigger.manual: 'manual',
  PumpTrigger.schedule: 'schedule',
};

_$DeviceHistoryBundleImpl _$$DeviceHistoryBundleImplFromJson(
        Map<String, dynamic> json) =>
    _$DeviceHistoryBundleImpl(
      points: (json['points'] as List<dynamic>)
          .map((e) => HistoryPoint.fromJson(e as Map<String, dynamic>))
          .toList(),
      pumpLogs: (json['pumpLogs'] as List<dynamic>)
          .map((e) => PumpLogEntry.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$DeviceHistoryBundleImplToJson(
        _$DeviceHistoryBundleImpl instance) =>
    <String, dynamic>{
      'points': instance.points,
      'pumpLogs': instance.pumpLogs,
    };
