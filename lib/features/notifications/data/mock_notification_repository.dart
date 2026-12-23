import '../domain/alert_item.dart';
import '../domain/notification_repository.dart';

class MockNotificationRepository implements NotificationRepository {
  final List<AlertItem> _alerts = [
    AlertItem(
      id: 'alt_01',
      deviceName: 'Greenhouse',
      kind: AlertKind.deviceOffline,
      timestamp: DateTime.now().subtract(const Duration(minutes: 42)),
      isRead: false,
    ),
    AlertItem(
      id: 'alt_02',
      deviceName: 'Greenhouse',
      kind: AlertKind.drySoil,
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
      isRead: false,
    ),
    AlertItem(
      id: 'alt_03',
      deviceName: 'Garden 1',
      kind: AlertKind.lowTank,
      timestamp: DateTime.now().subtract(const Duration(hours: 5)),
      isRead: false,
    ),
    AlertItem(
      id: 'alt_04',
      deviceName: 'Garden 1',
      kind: AlertKind.drySoil,
      timestamp: DateTime.now().subtract(const Duration(days: 1)),
      isRead: true,
    ),
    AlertItem(
      id: 'alt_05',
      deviceName: 'Greenhouse',
      kind: AlertKind.sensorFailure,
      timestamp: DateTime.now().subtract(const Duration(days: 2)),
      isRead: true,
    ),
    AlertItem(
      id: 'alt_06',
      deviceName: 'Garden 1',
      kind: AlertKind.lowTank,
      timestamp: DateTime.now().subtract(const Duration(days: 4)),
      isRead: true,
    ),
  ];

  NotificationPreferences _prefs = const NotificationPreferences();

  @override
  Future<List<AlertItem>> fetchAlerts() async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    return List<AlertItem>.unmodifiable(_alerts);
  }

  @override
  Future<void> markAllRead() async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    for (var i = 0; i < _alerts.length; i++) {
      _alerts[i] = _alerts[i].copyWith(isRead: true);
    }
  }

  @override
  Future<void> markRead(String id) async {
    final idx = _alerts.indexWhere((a) => a.id == id);
    if (idx != -1) {
      _alerts[idx] = _alerts[idx].copyWith(isRead: true);
    }
  }

  @override
  Future<NotificationPreferences> fetchPreferences() async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    return _prefs;
  }

  @override
  Future<NotificationPreferences> savePreferences(
    NotificationPreferences prefs,
  ) async {
    await Future<void>.delayed(const Duration(milliseconds: 350));
    _prefs = prefs;
    return _prefs;
  }
}
