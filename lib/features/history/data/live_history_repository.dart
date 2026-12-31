import '../../../core/services/firebase_rtdb_service.dart';
import '../domain/history_data.dart';
import '../domain/history_repository.dart';

class LiveHistoryRepository implements HistoryRepository {
  LiveHistoryRepository({required FirebaseRtdbService rtdb}) : _rtdb = rtdb;

  final FirebaseRtdbService _rtdb;

  @override
  Future<DeviceHistoryBundle> fetchHistory({
    required String deviceId,
    required HistoryRange range,
  }) async {
    final limit = switch (range) {
      HistoryRange.h24 => 120,
      HistoryRange.d7 => 300,
      HistoryRange.d30 => 500,
    };
    final cutoff = DateTime.now().subtract(
      switch (range) {
        HistoryRange.h24 => const Duration(hours: 24),
        HistoryRange.d7 => const Duration(days: 7),
        HistoryRange.d30 => const Duration(days: 30),
      },
    );

    Map<String, dynamic> historyMap = const {};
    Map<String, dynamic> eventsMap = const {};
    try {
      historyMap = await _rtdb.getHistory(deviceId, limitToLast: limit);
    } catch (_) {}
    try {
      eventsMap = await _rtdb.getEvents(deviceId, limitToLast: 120);
    } catch (_) {}

    final points = <HistoryPoint>[];
    for (final value in historyMap.values) {
      if (value is! Map<String, dynamic>) continue;
      final rawTs = value['timestamp'];
      if (rawTs is! int || rawTs <= 0) continue;
      final ts = DateTime.fromMillisecondsSinceEpoch(rawTs * 1000);
      if (ts.isBefore(cutoff)) continue;
      final moisture = (value['soil_moisture'] as num?)?.toDouble() ?? 0.0;
      points.add(
        HistoryPoint(
          timestamp: ts,
          moisturePercent: moisture,
          temperatureC: (value['temperature_c'] as num?)?.toDouble() ?? 0.0,
          humidityPercent:
              (value['humidity_percent'] as num?)?.toDouble() ?? 0.0,
        ),
      );
    }
    points.sort((a, b) => a.timestamp.compareTo(b.timestamp));

    final sortedEvents = <({String id, String event, DateTime ts})>[];
    for (final entry in eventsMap.entries) {
      final value = entry.value;
      if (value is! Map<String, dynamic>) continue;
      final eventName = (value['event'] as String?)?.toUpperCase() ?? '';
      final rawTs = value['timestamp'];
      if (eventName.isEmpty || rawTs is! int || rawTs <= 0) continue;
      sortedEvents.add((
        id: entry.key,
        event: eventName,
        ts: DateTime.fromMillisecondsSinceEpoch(rawTs * 1000),
      ));
    }
    sortedEvents.sort((a, b) => a.ts.compareTo(b.ts));

    final pumpLogs = <PumpLogEntry>[];
    ({String id, DateTime ts})? activeStart;
    for (final ev in sortedEvents) {
      if (ev.event == 'PUMP_STARTED') {
        activeStart = (id: ev.id, ts: ev.ts);
      } else if (ev.event == 'PUMP_STOPPED' && activeStart != null) {
        final durationMin = ev.ts
            .difference(activeStart.ts)
            .inMinutes
            .clamp(1, 300);
        if (!activeStart.ts.isBefore(cutoff)) {
          pumpLogs.add(
            PumpLogEntry(
              id: activeStart.id,
              startedAt: activeStart.ts,
              durationMinutes: durationMin,
              trigger: PumpTrigger.auto,
            ),
          );
        }
        activeStart = null;
      }
    }

    return DeviceHistoryBundle(
      points: points,
      pumpLogs: pumpLogs.reversed.toList(),
    );
  }
}
