import 'package:freezed_annotation/freezed_annotation.dart';

part 'sensor_reading.freezed.dart';
part 'sensor_reading.g.dart';

enum IrrigationMode { auto, manual }

@freezed
class SensorReading with _$SensorReading {
  const factory SensorReading({
    required String deviceId,
    required double moisturePercent,
    required double temperatureC,
    required double humidityPercent,
    required double tankLevelPercent,
    required bool pumpOn,
    required IrrigationMode mode,
    required DateTime timestamp,
  }) = _SensorReading;

  factory SensorReading.fromJson(Map<String, dynamic> json) =>
      _$SensorReadingFromJson(json);
}
