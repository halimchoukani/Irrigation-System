import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/config/backend_config.dart';
import '../../../core/services/backend_providers.dart';
import '../data/live_sensor_repository.dart';
import '../data/mock_sensor_repository.dart';
import '../domain/sensor_reading.dart';
import '../domain/sensor_repository.dart';

final mockSensorRepositoryInstanceProvider = Provider<MockSensorRepository>(
  (ref) => MockSensorRepository(),
);

final sensorRepositoryProvider = Provider<SensorRepository>((ref) {
  if (BackendConfig.useMockData) {
    return ref.watch(mockSensorRepositoryInstanceProvider);
  }
  return LiveSensorRepository(
    rtdb: ref.watch(firebaseRtdbServiceProvider),
    mqtt: ref.watch(mqttServiceProvider),
  );
});

final deviceReadingStreamProvider =
    StreamProvider.family<SensorReading, String>((ref, deviceId) {
  return ref.watch(sensorRepositoryProvider).watchDeviceReadings(deviceId);
});
