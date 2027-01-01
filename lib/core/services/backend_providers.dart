import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'esp32_ble_service.dart';
import 'firebase_rtdb_service.dart';
import 'mqtt_service.dart';

final firebaseRtdbServiceProvider = Provider<FirebaseRtdbService>((ref) {
  final service = FirebaseRtdbService();
  ref.onDispose(service.dispose);
  return service;
});

final mqttServiceProvider = Provider<IrrigationMqttService>((ref) {
  final service = IrrigationMqttService();
  ref.onDispose(() {
    service.dispose();
  });
  return service;
});

final esp32BleServiceProvider = Provider<Esp32BleService>((ref) {
  final service = Esp32BleService();
  ref.onDispose(() {
    service.dispose();
  });
  return service;
});

final esp32BleStatusProvider =
    StreamProvider<Esp32BleConnectionStatus>((ref) async* {
  final service = ref.watch(esp32BleServiceProvider);
  yield service.status;
  yield* service.statusStream;
});

final esp32BleTelemetryProvider =
    StreamProvider<Map<String, dynamic>>((ref) {
  return ref.watch(esp32BleServiceProvider).telemetryStream;
});
