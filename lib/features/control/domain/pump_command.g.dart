// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pump_command.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PumpStateImpl _$$PumpStateImplFromJson(Map<String, dynamic> json) =>
    _$PumpStateImpl(
      deviceId: json['deviceId'] as String,
      isOn: json['isOn'] as bool,
      isPending: json['isPending'] as bool,
      mode: $enumDecode(_$IrrigationModeEnumMap, json['mode']),
      manualDurationMinutes: (json['manualDurationMinutes'] as num).toInt(),
      maxRuntimeMinutes: (json['maxRuntimeMinutes'] as num).toInt(),
      startedAt: json['startedAt'] == null
          ? null
          : DateTime.parse(json['startedAt'] as String),
    );

Map<String, dynamic> _$$PumpStateImplToJson(_$PumpStateImpl instance) =>
    <String, dynamic>{
      'deviceId': instance.deviceId,
      'isOn': instance.isOn,
      'isPending': instance.isPending,
      'mode': _$IrrigationModeEnumMap[instance.mode]!,
      'manualDurationMinutes': instance.manualDurationMinutes,
      'maxRuntimeMinutes': instance.maxRuntimeMinutes,
      'startedAt': instance.startedAt?.toIso8601String(),
    };

const _$IrrigationModeEnumMap = {
  IrrigationMode.auto: 'auto',
  IrrigationMode.manual: 'manual',
};
