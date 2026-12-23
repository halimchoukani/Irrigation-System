// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'alert_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AlertItemImpl _$$AlertItemImplFromJson(Map<String, dynamic> json) =>
    _$AlertItemImpl(
      id: json['id'] as String,
      deviceName: json['deviceName'] as String,
      kind: $enumDecode(_$AlertKindEnumMap, json['kind']),
      timestamp: DateTime.parse(json['timestamp'] as String),
      isRead: json['isRead'] as bool,
    );

Map<String, dynamic> _$$AlertItemImplToJson(_$AlertItemImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'deviceName': instance.deviceName,
      'kind': _$AlertKindEnumMap[instance.kind]!,
      'timestamp': instance.timestamp.toIso8601String(),
      'isRead': instance.isRead,
    };

const _$AlertKindEnumMap = {
  AlertKind.drySoil: 'drySoil',
  AlertKind.lowTank: 'lowTank',
  AlertKind.deviceOffline: 'deviceOffline',
  AlertKind.sensorFailure: 'sensorFailure',
};

_$NotificationPreferencesImpl _$$NotificationPreferencesImplFromJson(
        Map<String, dynamic> json) =>
    _$NotificationPreferencesImpl(
      drySoilEnabled: json['drySoilEnabled'] as bool? ?? true,
      lowTankEnabled: json['lowTankEnabled'] as bool? ?? true,
      deviceOfflineEnabled: json['deviceOfflineEnabled'] as bool? ?? true,
      sensorFailureEnabled: json['sensorFailureEnabled'] as bool? ?? true,
      offlineTimeoutMinutes:
          (json['offlineTimeoutMinutes'] as num?)?.toInt() ?? 15,
    );

Map<String, dynamic> _$$NotificationPreferencesImplToJson(
        _$NotificationPreferencesImpl instance) =>
    <String, dynamic>{
      'drySoilEnabled': instance.drySoilEnabled,
      'lowTankEnabled': instance.lowTankEnabled,
      'deviceOfflineEnabled': instance.deviceOfflineEnabled,
      'sensorFailureEnabled': instance.sensorFailureEnabled,
      'offlineTimeoutMinutes': instance.offlineTimeoutMinutes,
    };
