import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/config/backend_config.dart';
import '../../../core/services/firebase_rtdb_service.dart';
import '../../../core/services/mqtt_service.dart';
import '../domain/device.dart';
import '../domain/device_repository.dart';

class LiveDeviceRepository implements DeviceRepository {
  LiveDeviceRepository({
    required FirebaseRtdbService rtdb,
    required IrrigationMqttService mqtt,
  })  : _rtdb = rtdb,
        _mqtt = mqtt;

  final FirebaseRtdbService _rtdb;
  final IrrigationMqttService _mqtt;

  static const _storageKey = 'verdant_live_devices_v1';

  Future<List<IrrigationDevice>> _loadStoredDevices() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw != null && raw.isNotEmpty) {
      try {
        final decoded = jsonDecode(raw) as List<dynamic>;
        return decoded
            .map((e) => IrrigationDevice.fromJson(e as Map<String, dynamic>))
            .toList();
      } catch (_) {}
    }

    final initial = [
      IrrigationDevice(
        id: BackendConfig.deviceId,
        name: BackendConfig.deviceName,
        isOnline: false,
        moisturePercent: 0,
        pumpOn: false,
        lastSeen: DateTime.now(),
        plantType: PlantIconType.tomato,
      ),
    ];
    await _saveStoredDevices(initial);
    return initial;
  }

  Future<void> _saveStoredDevices(List<IrrigationDevice> devices) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _storageKey,
      jsonEncode(devices.map((d) => d.toJson()).toList()),
    );
  }

  Future<IrrigationDevice> _enrichWithLiveState(
    IrrigationDevice device,
  ) async {
    var online = device.isOnline;
    var moisture = device.moisturePercent;
    var pumpOn = device.pumpOn;
    var lastSeen = device.lastSeen;

    final mqttTelemetry = _mqtt.latestTelemetryFor(device.id);
    if (mqttTelemetry != null) {
      moisture = mqttTelemetry.soilMoisture ?? moisture;
      pumpOn = mqttTelemetry.pumpRunning;
      lastSeen = mqttTelemetry.timestamp;
    }

    final mqttStatus = _mqtt.latestStatusFor(device.id);
    if (mqttStatus != null) {
      online = mqttStatus.online;
      lastSeen = mqttStatus.timestamp;
    }

    if (mqttTelemetry == null || mqttStatus == null) {
      try {
        final status = await _rtdb.getStatus(device.id);
        if (status != null) {
          online = status['online'] == true;
          final ts = status['timestamp'];
          if (ts is int && ts > 0) {
            lastSeen = DateTime.fromMillisecondsSinceEpoch(ts * 1000);
          }
        }
        final latest = await _rtdb.getLatest(device.id);
        if (latest != null) {
          moisture = (latest['soil_moisture'] as num?)?.toDouble() ?? moisture;
          pumpOn = latest['pump_running'] == true;
          final ts = latest['timestamp'];
          if (ts is int && ts > 0) {
            lastSeen = DateTime.fromMillisecondsSinceEpoch(ts * 1000);
          }
        }
      } catch (_) {}
    }

    return device.copyWith(
      isOnline: online,
      moisturePercent: moisture,
      pumpOn: pumpOn,
      lastSeen: lastSeen,
    );
  }

  @override
  Future<List<IrrigationDevice>> fetchDevices() async {
    final stored = await _loadStoredDevices();
    return Future.wait(stored.map(_enrichWithLiveState));
  }

  @override
  Future<List<DiscoveredBleDevice>> scanBleDevices() async {
    await Future<void>.delayed(const Duration(milliseconds: 900));
    return [
      DiscoveredBleDevice(
        macAddress: '24:6F:28:9A:1C:04',
        advertisedName: 'ESP32-${BackendConfig.deviceId}',
        rssi: -52,
      ),
    ];
  }

  @override
  Future<List<String>> scanWifiNetworks() async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    return const ['Local_WiFi_2.4G'];
  }

  @override
  Stream<String> provisionDevice({
    required DiscoveredBleDevice bleDevice,
    required String ssid,
    required String wifiPassword,
  }) async* {
    yield 'ble_handshake';
    await Future<void>.delayed(const Duration(milliseconds: 500));
    yield 'wifi_credentials';
    await Future<void>.delayed(const Duration(milliseconds: 500));
    if (wifiPassword.trim().length < 4) {
      throw Exception('Wi-Fi authentication failed');
    }
    yield 'telemetry_check';
    await Future<void>.delayed(const Duration(milliseconds: 500));
  }

  @override
  Future<IrrigationDevice> registerProvisionedDevice({
    required String name,
    required PlantIconType plantType,
  }) async {
    final devices = await _loadStoredDevices();
    final id = BackendConfig.deviceId;
    final existingIdx = devices.indexWhere((d) => d.id == id);
    final device = IrrigationDevice(
      id: existingIdx == -1 ? id : 'device_${devices.length + 1}',
      name: name.trim(),
      isOnline: false,
      moisturePercent: 0,
      pumpOn: false,
      lastSeen: DateTime.now(),
      plantType: plantType,
    );
    devices.add(device);
    await _saveStoredDevices(devices);
    return _enrichWithLiveState(device);
  }

  @override
  Future<IrrigationDevice> renameDevice(String id, String newName) async {
    final devices = await _loadStoredDevices();
    final idx = devices.indexWhere((d) => d.id == id);
    if (idx == -1) throw Exception('Device not found');
    final updated = devices[idx].copyWith(name: newName.trim());
    devices[idx] = updated;
    await _saveStoredDevices(devices);
    return _enrichWithLiveState(updated);
  }

  @override
  Future<void> deleteDevice(String id) async {
    final devices = await _loadStoredDevices();
    devices.removeWhere((d) => d.id == id);
    await _saveStoredDevices(devices);
  }
}
