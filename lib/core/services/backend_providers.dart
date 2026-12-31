import 'package:flutter_riverpod/flutter_riverpod.dart';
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
