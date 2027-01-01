import 'dart:async';
import 'dart:convert';
import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../features/devices/domain/device.dart';
import '../config/backend_config.dart';

/// Bluetooth connection status for an ESP32 device.
enum Esp32BleConnectionStatus {
  disconnected,
  connecting,
  connected,
  error,
}

/// Manages Bluetooth Low Energy (BLE) scanning, connection, Wi-Fi provisioning,
/// command writes, and telemetry notifications for an ESP32 device.
class Esp32BleService {
  BluetoothDevice? _connectedDevice;
  BluetoothCharacteristic? _wifiChar;
  BluetoothCharacteristic? _commandChar;
  BluetoothCharacteristic? _telemetryChar;

  StreamSubscription<BluetoothConnectionState>? _connectionSub;
  StreamSubscription<List<int>>? _telemetrySub;

  final _statusController =
      StreamController<Esp32BleConnectionStatus>.broadcast();
  final _telemetryController =
      StreamController<Map<String, dynamic>>.broadcast();
  final _rawDataController = StreamController<String>.broadcast();

  Esp32BleConnectionStatus _status = Esp32BleConnectionStatus.disconnected;

  Stream<Esp32BleConnectionStatus> get statusStream => _statusController.stream;
  Stream<Map<String, dynamic>> get telemetryStream =>
      _telemetryController.stream;
  Stream<String> get rawDataStream => _rawDataController.stream;

  Esp32BleConnectionStatus get status => _status;
  bool get isConnected =>
      _status == Esp32BleConnectionStatus.connected && _connectedDevice != null;
  String? get connectedDeviceId => _connectedDevice?.remoteId.str;
  String? get connectedDeviceName => _connectedDevice?.platformName.isNotEmpty == true
      ? _connectedDevice!.platformName
      : _connectedDevice?.advName;

  void _setStatus(Esp32BleConnectionStatus next) {
    _status = next;
    if (!_statusController.isClosed) {
      _statusController.add(next);
    }
  }

  /// Ensures BLE is supported, runtime permissions are granted, and the adapter
  /// is powered on.
  Future<void> ensureReady() async {
    if (kIsWeb) {
      throw UnsupportedError(
        'Bluetooth scanning is not supported on this web build.',
      );
    }

    final supported = await FlutterBluePlus.isSupported;
    if (!supported) {
      throw UnsupportedError('Bluetooth Low Energy is not supported here.');
    }

    if (Platform.isAndroid) {
      final statuses = await <Permission>[
        Permission.bluetoothScan,
        Permission.bluetoothConnect,
        Permission.locationWhenInUse,
      ].request();

      final scanDenied = statuses[Permission.bluetoothScan]?.isPermanentlyDenied == true ||
          statuses[Permission.bluetoothScan]?.isDenied == true;
      final connectDenied = statuses[Permission.bluetoothConnect]?.isPermanentlyDenied == true ||
          statuses[Permission.bluetoothConnect]?.isDenied == true;
      if (scanDenied || connectDenied) {
        throw StateError(
          'Bluetooth permissions are required to scan and connect to the ESP32.',
        );
      }
    }

    final currentState = await FlutterBluePlus.adapterState.first;
    if (currentState != BluetoothAdapterState.on) {
      if (Platform.isAndroid) {
        try {
          await FlutterBluePlus.turnOn();
        } catch (_) {
          // User may decline the system prompt; verify below.
        }
      }
      final updated = await FlutterBluePlus.adapterState
          .firstWhere(
            (s) => s == BluetoothAdapterState.on || s == BluetoothAdapterState.off,
            orElse: () => BluetoothAdapterState.off,
          )
          .timeout(
            const Duration(seconds: 6),
            onTimeout: () => BluetoothAdapterState.off,
          );
      if (updated != BluetoothAdapterState.on) {
        throw StateError('Please turn on Bluetooth to connect to your ESP32.');
      }
    }
  }

  /// Scans for nearby BLE devices and returns discovered results ordered with
  /// ESP32 / Verdant devices first, then by signal strength (RSSI).
  Future<List<DiscoveredBleDevice>> scanForDevices({
    Duration timeout = const Duration(seconds: 5),
    bool filterEsp32Only = false,
  }) async {
    await ensureReady();

    final discovered = <String, DiscoveredBleDevice>{};
    final sub = FlutterBluePlus.scanResults.listen((results) {
      for (final r in results) {
        final name = r.device.platformName.isNotEmpty
            ? r.device.platformName
            : r.advertisementData.advName;

        if (filterEsp32Only) {
          final lower = name.toLowerCase();
          final matchesName =
              lower.contains('esp') || lower.contains('verdant');
          final matchesService = r.advertisementData.serviceUuids.any(
            (u) =>
                u.str.toLowerCase() ==
                BackendConfig.bleServiceUuid.toLowerCase(),
          );
          if (!matchesName && !matchesService) continue;
        }

        // Skip completely unnamed background beacons to keep the list clean.
        if (name.trim().isEmpty) continue;

        final id = r.device.remoteId.str;
        discovered[id] = DiscoveredBleDevice(
          macAddress: id,
          advertisedName: name.trim(),
          rssi: r.rssi,
        );
      }
    });

    try {
      await FlutterBluePlus.startScan(timeout: timeout);
      await Future<void>.delayed(timeout);
    } finally {
      await FlutterBluePlus.stopScan();
      await sub.cancel();
    }

    final list = discovered.values.toList()
      ..sort((a, b) {
        final aEsp = a.advertisedName.toLowerCase().contains('esp') ||
            a.advertisedName.toLowerCase().contains('verdant');
        final bEsp = b.advertisedName.toLowerCase().contains('esp') ||
            b.advertisedName.toLowerCase().contains('verdant');
        if (aEsp != bEsp) return aEsp ? -1 : 1;
        return b.rssi.compareTo(a.rssi);
      });
    return list;
  }

  /// Connects to an ESP32 by its BLE remote ID / MAC address and discovers its
  /// GATT characteristics.
  Future<void> connect(
    String remoteId, {
    Duration timeout = const Duration(seconds: 12),
  }) async {
    await ensureReady();

    if (_connectedDevice?.remoteId.str == remoteId && isConnected) {
      return;
    }

    await disconnect();
    _setStatus(Esp32BleConnectionStatus.connecting);

    final device = BluetoothDevice.fromId(remoteId);
    _connectedDevice = device;

    try {
      await _connectionSub?.cancel();
      _connectionSub = device.connectionState.listen((state) {
        if (state == BluetoothConnectionState.connected) {
          _setStatus(Esp32BleConnectionStatus.connected);
        } else if (state == BluetoothConnectionState.disconnected) {
          _clearCharacteristics();
          _setStatus(Esp32BleConnectionStatus.disconnected);
        }
      });

      await device.connect(
        license: License.nonprofit,
        timeout: timeout,
      );
      await _discoverCharacteristics(device);
      _setStatus(Esp32BleConnectionStatus.connected);
    } catch (_) {
      _clearCharacteristics();
      _connectedDevice = null;
      _setStatus(Esp32BleConnectionStatus.error);
      rethrow;
    }
  }

  Future<void> _discoverCharacteristics(BluetoothDevice device) async {
    _clearCharacteristics();
    final services = await device.discoverServices();

    final serviceUuid = BackendConfig.bleServiceUuid.toLowerCase();
    final wifiUuid = BackendConfig.bleWifiCredentialsCharUuid.toLowerCase();
    final commandUuid = BackendConfig.bleCommandCharUuid.toLowerCase();
    final telemetryUuid = BackendConfig.bleTelemetryCharUuid.toLowerCase();

    for (final service in services) {
      final isTargetService = service.uuid.str.toLowerCase() == serviceUuid;
      for (final c in service.characteristics) {
        final uuid = c.uuid.str.toLowerCase();
        if (uuid == wifiUuid) {
          _wifiChar = c;
        } else if (uuid == commandUuid) {
          _commandChar = c;
        } else if (uuid == telemetryUuid) {
          _telemetryChar = c;
        } else if (isTargetService) {
          // Fallback mapping if custom firmware uses different characteristic UUIDs
          if (_wifiChar == null &&
              (c.properties.write || c.properties.writeWithoutResponse)) {
            _wifiChar = c;
          }
          if (_telemetryChar == null &&
              (c.properties.notify || c.properties.indicate)) {
            _telemetryChar = c;
          }
        }
      }
    }

    if (_telemetryChar != null &&
        (_telemetryChar!.properties.notify ||
            _telemetryChar!.properties.indicate)) {
      await _telemetryChar!.setNotifyValue(true);
      await _telemetrySub?.cancel();
      _telemetrySub = _telemetryChar!.onValueReceived.listen(_handleBytes);
    }
  }

  void _handleBytes(List<int> bytes) {
    final text = utf8.decode(bytes, allowMalformed: true).trim();
    if (text.isEmpty) return;
    if (!_rawDataController.isClosed) {
      _rawDataController.add(text);
    }
    try {
      final parsed = jsonDecode(text);
      if (parsed is Map<String, dynamic> && !_telemetryController.isClosed) {
        _telemetryController.add(parsed);
      }
    } catch (_) {
      // Non-JSON payload; still exposed via rawDataStream.
    }
  }

  /// Writes Wi-Fi credentials as JSON to the ESP32 provisioning characteristic.
  Future<void> sendWifiCredentials({
    required String ssid,
    required String password,
  }) async {
    final char = _wifiChar ?? _commandChar;
    if (!isConnected || char == null) {
      throw StateError(
        'ESP32 BLE provisioning characteristic is not available. '
        'Check BLE_SERVICE_UUID and BLE_WIFI_CHAR_UUID in .env.',
      );
    }
    final payload = utf8.encode(
      jsonEncode(<String, String>{
        'ssid': ssid.trim(),
        'password': password,
      }),
    );
    await char.write(
      payload,
      withoutResponse: !char.properties.write &&
          char.properties.writeWithoutResponse,
    );
  }

  /// Sends a JSON command payload (for example `{"action": "pump_on"}`) over BLE.
  Future<void> sendCommand(Map<String, dynamic> payload) async {
    final char = _commandChar ?? _wifiChar;
    if (!isConnected || char == null) {
      throw StateError('Not connected to an ESP32 command characteristic.');
    }
    final bytes = utf8.encode(jsonEncode(payload));
    await char.write(
      bytes,
      withoutResponse: !char.properties.write &&
          char.properties.writeWithoutResponse,
    );
  }

  /// Disconnects from the current ESP32 device, if any.
  Future<void> disconnect() async {
    await _telemetrySub?.cancel();
    _telemetrySub = null;
    await _connectionSub?.cancel();
    _connectionSub = null;

    final device = _connectedDevice;
    _connectedDevice = null;
    _clearCharacteristics();

    if (device != null) {
      try {
        await device.disconnect();
      } catch (_) {}
    }
    _setStatus(Esp32BleConnectionStatus.disconnected);
  }

  void _clearCharacteristics() {
    _wifiChar = null;
    _commandChar = null;
    _telemetryChar = null;
  }

  Future<void> dispose() async {
    await disconnect();
    await _statusController.close();
    await _telemetryController.close();
    await _rawDataController.close();
  }
}
