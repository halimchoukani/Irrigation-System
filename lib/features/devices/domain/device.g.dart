// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$IrrigationDeviceImpl _$$IrrigationDeviceImplFromJson(
        Map<String, dynamic> json) =>
    _$IrrigationDeviceImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      isOnline: json['isOnline'] as bool,
      moisturePercent: (json['moisturePercent'] as num).toDouble(),
      pumpOn: json['pumpOn'] as bool,
      lastSeen: DateTime.parse(json['lastSeen'] as String),
      plantType:
          $enumDecodeNullable(_$PlantIconTypeEnumMap, json['plantType']) ??
              PlantIconType.leaf,
      hardwareModel: json['hardwareModel'] as String? ?? 'ESP32-WROOM-32',
    );

Map<String, dynamic> _$$IrrigationDeviceImplToJson(
        _$IrrigationDeviceImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'isOnline': instance.isOnline,
      'moisturePercent': instance.moisturePercent,
      'pumpOn': instance.pumpOn,
      'lastSeen': instance.lastSeen.toIso8601String(),
      'plantType': _$PlantIconTypeEnumMap[instance.plantType]!,
      'hardwareModel': instance.hardwareModel,
    };

const _$PlantIconTypeEnumMap = {
  PlantIconType.tomato: 'tomato',
  PlantIconType.leaf: 'leaf',
  PlantIconType.sprout: 'sprout',
  PlantIconType.flower: 'flower',
  PlantIconType.tree: 'tree',
};

_$DiscoveredBleDeviceImpl _$$DiscoveredBleDeviceImplFromJson(
        Map<String, dynamic> json) =>
    _$DiscoveredBleDeviceImpl(
      macAddress: json['macAddress'] as String,
      advertisedName: json['advertisedName'] as String,
      rssi: (json['rssi'] as num).toInt(),
    );

Map<String, dynamic> _$$DiscoveredBleDeviceImplToJson(
        _$DiscoveredBleDeviceImpl instance) =>
    <String, dynamic>{
      'macAddress': instance.macAddress,
      'advertisedName': instance.advertisedName,
      'rssi': instance.rssi,
    };
