import 'dart:math';
import '../domain/history_data.dart';
import '../domain/history_repository.dart';

class MockHistoryRepository implements HistoryRepository {
  @override
  Future<DeviceHistoryBundle> fetchHistory({
    required String deviceId,
    required HistoryRange range,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    final count = switch (range) {
      HistoryRange.h24 => 24,
      HistoryRange.d7 => 42,
      HistoryRange.d30 => 60,
    };
    final stepHours = switch (range) {
      HistoryRange.h24 => 1,
      HistoryRange.d7 => 4,
      HistoryRange.d30 => 12,
    };

    final now = DateTime.now();
    final points = List<HistoryPoint>.generate(count, (i) {
      final t = now.subtract(Duration(hours: (count - 1 - i) * stepHours));
      final wave = sin(i * 0.45);
      final moisture = (48 + wave * 18 + cos(i * 0.19) * 8).clamp(20.0, 82.0);
      final temp = (25 + sin(i * 0.55) * 5.5).clamp(18.0, 35.0);
      final humidity = (56 - sin(i * 0.5) * 14).clamp(30.0, 82.0);
      return HistoryPoint(
        timestamp: t,
        moisturePercent: double.parse(moisture.toStringAsFixed(1)),
        temperatureC: double.parse(temp.toStringAsFixed(1)),
        humidityPercent: double.parse(humidity.toStringAsFixed(1)),
      );
    });

    final logs = List<PumpLogEntry>.generate(10, (i) {
      final triggers = [
        PumpTrigger.auto,
        PumpTrigger.schedule,
        PumpTrigger.manual,
      ];
      return PumpLogEntry(
        id: 'log_${deviceId}_$i',
        startedAt: now.subtract(Duration(hours: 4 + i * 14)),
        durationMinutes: 6 + (i % 4) * 3,
        trigger: triggers[i % triggers.length],
      );
    });

    return DeviceHistoryBundle(points: points, pumpLogs: logs);
  }
}
