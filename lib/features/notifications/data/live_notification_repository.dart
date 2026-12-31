import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/config/backend_config.dart';
import '../../../core/services/firebase_rtdb_service.dart';
import '../domain/alert_item.dart';
import '../domain/notification_repository.dart';

class LiveNotificationRepository implements NotificationRepository {
  LiveNotificationRepository({required FirebaseRtdbService rtdb}) : _rtdb = rtdb;

  final FirebaseRtdbService _rtdb;

  static const _readIdsKey = 'verdant_read_alert_ids_v1';
  static const _prefsKey = 'verdant_notification_prefs_v1';

  Future<Set<String>> _loadReadIds() async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getStringList(_readIdsKey) ?? const <String>[]).toSet();
  }

  Future<void> _saveReadIds(Set<String> ids) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_readIdsKey, ids.toList());
  }

  @override
  Future<List<AlertItem>> fetchAlerts() async {
    final deviceId = BackendConfig.deviceId;
    final deviceName = BackendConfig.deviceName;
    final readIds = await _loadReadIds();
    final alerts = <AlertItem>[];

    try {
      final eventsMap = await _rtdb.getEvents(deviceId, limitToLast: 100);
      for (final entry in eventsMap.entries) {
        final value = entry.value;
        if (value is! Map<String, dynamic>) continue;
        final eventName = (value['event'] as String?)?.toUpperCase() ?? '';
        final rawTs = value['timestamp'];
        if (rawTs is! int || rawTs <= 0) continue;

        final kind = switch (eventName) {
          'WATER_TANK_EMPTY' => AlertKind.lowTank,
          'SENSOR_ERROR' => AlertKind.sensorFailure,
          'SAFETY_STOP' => AlertKind.sensorFailure,
          _ => null,
        };
        if (kind == null) continue;

        alerts.add(
          AlertItem(
            id: entry.key,
            deviceName: deviceName,
            kind: kind,
            timestamp: DateTime.fromMillisecondsSinceEpoch(rawTs * 1000),
            isRead: readIds.contains(entry.key),
          ),
        );
      }

      final status = await _rtdb.getStatus(deviceId);
      if (status != null && status['online'] == false) {
        final rawTs = status['timestamp'];
        final ts = rawTs is int && rawTs > 0
            ? DateTime.fromMillisecondsSinceEpoch(rawTs * 1000)
            : DateTime.now();
        final offlineId = 'offline_${ts.millisecondsSinceEpoch ~/ 1000}';
        alerts.add(
          AlertItem(
            id: offlineId,
            deviceName: deviceName,
            kind: AlertKind.deviceOffline,
            timestamp: ts,
            isRead: readIds.contains(offlineId),
          ),
        );
      }
    } catch (_) {}

    alerts.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    return alerts;
  }

  @override
  Future<void> markAllRead() async {
    final current = await fetchAlerts();
    final readIds = await _loadReadIds();
    for (final alert in current) {
      readIds.add(alert.id);
    }
    await _saveReadIds(readIds);
  }

  @override
  Future<void> markRead(String id) async {
    final readIds = await _loadReadIds();
    readIds.add(id);
    await _saveReadIds(readIds);
  }

  @override
  Future<NotificationPreferences> fetchPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_prefsKey);
    if (raw != null && raw.isNotEmpty) {
      try {
        return NotificationPreferences.fromJson(
          jsonDecode(raw) as Map<String, dynamic>,
        );
      } catch (_) {}
    }
    return const NotificationPreferences();
  }

  @override
  Future<NotificationPreferences> savePreferences(
    NotificationPreferences prefs,
  ) async {
    final storage = await SharedPreferences.getInstance();
    await storage.setString(_prefsKey, jsonEncode(prefs.toJson()));
    return prefs;
  }
}
