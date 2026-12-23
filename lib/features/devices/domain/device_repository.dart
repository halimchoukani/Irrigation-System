import 'device.dart';

abstract interface class DeviceRepository {
  Future<List<IrrigationDevice>> fetchDevices();
  Future<List<DiscoveredBleDevice>> scanBleDevices();
  Future<List<String>> scanWifiNetworks();
  Stream<String> provisionDevice({
    required DiscoveredBleDevice bleDevice,
    required String ssid,
    required String wifiPassword,
  });
  Future<IrrigationDevice> registerProvisionedDevice({
    required String name,
    required PlantIconType plantType,
  });
  Future<IrrigationDevice> renameDevice(String id, String newName);
  Future<void> deleteDevice(String id);
}
