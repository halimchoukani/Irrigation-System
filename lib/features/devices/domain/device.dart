import 'package:freezed_annotation/freezed_annotation.dart';

part 'device.freezed.dart';
part 'device.g.dart';

enum PlantIconType { tomato, leaf, sprout, flower, tree }

@freezed
class IrrigationDevice with _$IrrigationDevice {
  const factory IrrigationDevice({
    required String id,
    required String name,
    required bool isOnline,
    required double moisturePercent,
    required bool pumpOn,
    required DateTime lastSeen,
    @Default(PlantIconType.leaf) PlantIconType plantType,
    @Default('ESP32-WROOM-32') String hardwareModel,
  }) = _IrrigationDevice;

  factory IrrigationDevice.fromJson(Map<String, dynamic> json) =>
      _$IrrigationDeviceFromJson(json);
}

@freezed
class DiscoveredBleDevice with _$DiscoveredBleDevice {
  const factory DiscoveredBleDevice({
    required String macAddress,
    required String advertisedName,
    required int rssi,
  }) = _DiscoveredBleDevice;

  factory DiscoveredBleDevice.fromJson(Map<String, dynamic> json) =>
      _$DiscoveredBleDeviceFromJson(json);
}
