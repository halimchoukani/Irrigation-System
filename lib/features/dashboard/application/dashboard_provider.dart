import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/mock_sensor_repository.dart';
import '../domain/sensor_reading.dart';
import '../domain/sensor_repository.dart';

final mockSensorRepositoryInstanceProvider = Provider<MockSensorRepository>(
  (ref) => MockSensorRepository(),
);

final sensorRepositoryProvider = Provider<SensorRepository>(
  (ref) => ref.watch(mockSensorRepositoryInstanceProvider),
);

final deviceReadingStreamProvider =
    StreamProvider.family<SensorReading, String>((ref, deviceId) {
  return ref.watch(sensorRepositoryProvider).watchDeviceReadings(deviceId);
});
