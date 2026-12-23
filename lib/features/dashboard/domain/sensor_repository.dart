import 'sensor_reading.dart';

abstract interface class SensorRepository {
  Stream<SensorReading> watchDeviceReadings(String deviceId);
  Future<SensorReading> fetchLatestReading(String deviceId);
}
