import '../domain/device.dart';
import '../domain/device_repository.dart';

class MockDeviceRepository implements DeviceRepository {
  final List<IrrigationDevice> _devices = [
    IrrigationDevice(
      id: 'esp32_garden_01',
      name: 'Garden 1',
      isOnline: true,
      moisturePercent: 46,
      pumpOn: false,
      lastSeen: DateTime.now(),
      plantType: PlantIconType.tomato,
    ),
    IrrigationDevice(
      id: 'esp32_greenhouse_02',
      name: 'Greenhouse',
      isOnline: false,
      moisturePercent: 28,
      pumpOn: false,
      lastSeen: DateTime.now().subtract(const Duration(minutes: 42)),
      plantType: PlantIconType.sprout,
    ),
  ];

  @override
  Future<List<IrrigationDevice>> fetchDevices() async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    return List<IrrigationDevice>.unmodifiable(_devices);
  }

  @override
  Future<List<DiscoveredBleDevice>> scanBleDevices() async {
    await Future<void>.delayed(const Duration(milliseconds: 1400));
    return const [
      DiscoveredBleDevice(
        macAddress: '24:6F:28:9A:1C:04',
        advertisedName: 'VerdantESP-4A1C',
        rssi: -52,
      ),
      DiscoveredBleDevice(
        macAddress: '30:AE:A4:7B:21:E8',
        advertisedName: 'VerdantESP-21E8',
        rssi: -68,
      ),
    ];
  }

  @override
  Future<List<String>> scanWifiNetworks() async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    return const [
      'Farmhouse_2.4G',
      'Greenhouse_Mesh',
      'Orchard_Repeater',
    ];
  }

  @override
  Stream<String> provisionDevice({
    required DiscoveredBleDevice bleDevice,
    required String ssid,
    required String wifiPassword,
  }) async* {
    yield 'ble_handshake';
    await Future<void>.delayed(const Duration(milliseconds: 900));
    yield 'wifi_credentials';
    await Future<void>.delayed(const Duration(milliseconds: 1100));
    if (wifiPassword.trim().length < 4) {
      throw Exception('Wi-Fi authentication failed');
    }
    yield 'telemetry_check';
    await Future<void>.delayed(const Duration(milliseconds: 900));
  }

  @override
  Future<IrrigationDevice> registerProvisionedDevice({
    required String name,
    required PlantIconType plantType,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    final device = IrrigationDevice(
      id: 'esp32_${DateTime.now().millisecondsSinceEpoch}',
      name: name.trim(),
      isOnline: true,
      moisturePercent: 52,
      pumpOn: false,
      lastSeen: DateTime.now(),
      plantType: plantType,
    );
    _devices.add(device);
    return device;
  }

  @override
  Future<IrrigationDevice> renameDevice(String id, String newName) async {
    await Future<void>.delayed(const Duration(milliseconds: 350));
    final idx = _devices.indexWhere((d) => d.id == id);
    if (idx == -1) throw Exception('Device not found');
    final updated = _devices[idx].copyWith(name: newName.trim());
    _devices[idx] = updated;
    return updated;
  }

  @override
  Future<void> deleteDevice(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 350));
    _devices.removeWhere((d) => d.id == id);
  }
}
