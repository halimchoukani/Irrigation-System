import 'alert_item.dart';

abstract interface class NotificationRepository {
  Future<List<AlertItem>> fetchAlerts();
  Future<void> markAllRead();
  Future<void> markRead(String id);
  Future<NotificationPreferences> fetchPreferences();
  Future<NotificationPreferences> savePreferences(NotificationPreferences prefs);
}
