import 'dart:async';
import 'dart:math';
import '../../../core/constants/app_constants.dart';
import '../domain/sensor_reading.dart';
import '../domain/sensor_repository.dart';

class MockSensorRepository implements SensorRepository {
  final _random = Random(42);
  final Map<String, SensorReading> _latestByDevice = {
    'esp32_garden_01': SensorReading(
      deviceId: 'esp32_garden_01',
      moisturePercent: 46.0,
      temperatureC: 24.8,
      humidityPercent: 56.0,
      tankLevelPercent: 74.0,
      pumpOn: false,
      mode: IrrigationMode.manual,
      timestamp: DateTime.now(),
    ),
    'esp32_greenhouse_02': SensorReading(
      deviceId: 'esp32_greenhouse_02',
      moisturePercent: 28.0,
      temperatureC: 29.4,
      humidityPercent: 68.0,
      tankLevelPercent: 41.0,
      pumpOn: false,
      mode: IrrigationMode.auto,
      timestamp: DateTime.now().subtract(const Duration(minutes: 42)),
    ),
  };

  void applyExternalControlState({
    required String deviceId,
    bool? pumpOn,
    IrrigationMode? mode,
  }) {
    final current = _latestByDevice[deviceId] ?? _seedFor(deviceId);
    _latestByDevice[deviceId] = current.copyWith(
      pumpOn: pumpOn ?? current.pumpOn,
      mode: mode ?? current.mode,
      timestamp: DateTime.now(),
    );
  }

  SensorReading _seedFor(String deviceId) {
    return SensorReading(
      deviceId: deviceId,
      moisturePercent: 50,
      temperatureC: 23.5,
      humidityPercent: 55,
      tankLevelPercent: 80,
      pumpOn: false,
      mode: IrrigationMode.manual,
      timestamp: DateTime.now(),
    );
  }

  @override
  Future<SensorReading> fetchLatestReading(String deviceId) async {
    await Future<void>.delayed(const Duration(milliseconds: 450));
    return _latestByDevice[deviceId] ?? _seedFor(deviceId);
  }

  @override
  Stream<SensorReading> watchDeviceReadings(String deviceId) async* {
    var current = _latestByDevice[deviceId] ?? _seedFor(deviceId);
    yield current;

    await for (final _
        in Stream<void>.periodic(AppConstants.sensorStreamInterval)) {
      current = _latestByDevice[deviceId] ?? current;
      if (deviceId == 'esp32_greenhouse_02') {
        yield current;
        continue;
      }

      final moistureStep = (_random.nextDouble() - 0.48) * 3.2 +
          (current.pumpOn ? 1.8 : -0.2);
      final nextMoisture = (current.moisturePercent + moistureStep)
          .clamp(20.0, 80.0);
      final nextTemp = (current.temperatureC + (_random.nextDouble() - 0.5) * 0.6)
          .clamp(18.0, 35.0);
      final nextHumidity =
          (current.humidityPercent + (_random.nextDouble() - 0.5) * 1.6)
              .clamp(30.0, 80.0);
      final tankDrop = current.pumpOn ? 0.45 : 0.05;
      final nextTank = (current.tankLevelPercent - tankDrop).clamp(5.0, 100.0);

      current = current.copyWith(
        moisturePercent: double.parse(nextMoisture.toStringAsFixed(1)),
        temperatureC: double.parse(nextTemp.toStringAsFixed(1)),
        humidityPercent: double.parse(nextHumidity.toStringAsFixed(1)),
        tankLevelPercent: double.parse(nextTank.toStringAsFixed(1)),
        timestamp: DateTime.now(),
      );
      _latestByDevice[deviceId] = current;
      yield current;
    }
  }
}
