import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/config/backend_config.dart';
import '../../../core/services/backend_providers.dart';
import '../data/live_notification_repository.dart';
import '../data/mock_notification_repository.dart';
import '../domain/alert_item.dart';
import '../domain/notification_repository.dart';

final notificationRepositoryProvider = Provider<NotificationRepository>((ref) {
  if (BackendConfig.useMockData) {
    return MockNotificationRepository();
  }
  return LiveNotificationRepository(
    rtdb: ref.watch(firebaseRtdbServiceProvider),
  );
});

final alertsControllerProvider =
    AsyncNotifierProvider<AlertsController, List<AlertItem>>(
  AlertsController.new,
);

final unreadAlertsCountProvider = Provider<int>((ref) {
  final list = ref.watch(alertsControllerProvider).valueOrNull ?? [];
  return list.where((a) => !a.isRead).length;
});

final notificationPreferencesProvider = AsyncNotifierProvider<
    NotificationPreferencesController, NotificationPreferences>(
  NotificationPreferencesController.new,
);

class AlertsController extends AsyncNotifier<List<AlertItem>> {
  @override
  Future<List<AlertItem>> build() {
    return ref.read(notificationRepositoryProvider).fetchAlerts();
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref.read(notificationRepositoryProvider).fetchAlerts(),
    );
  }

  Future<void> markAllRead() async {
    await ref.read(notificationRepositoryProvider).markAllRead();
    final current = state.valueOrNull ?? [];
    state = AsyncData([for (final a in current) a.copyWith(isRead: true)]);
  }

  Future<void> markRead(String id) async {
    await ref.read(notificationRepositoryProvider).markRead(id);
    final current = state.valueOrNull ?? [];
    state = AsyncData([
      for (final a in current) a.id == id ? a.copyWith(isRead: true) : a,
    ]);
  }
}

class NotificationPreferencesController
    extends AsyncNotifier<NotificationPreferences> {
  @override
  Future<NotificationPreferences> build() {
    return ref.read(notificationRepositoryProvider).fetchPreferences();
  }

  Future<void> updatePrefs(NotificationPreferences next) async {
    state = AsyncData(next);
    await ref.read(notificationRepositoryProvider).savePreferences(next);
  }
}
