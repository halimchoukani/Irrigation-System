import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/alert_tile.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/error_state.dart';
import '../../../core/widgets/loading_shimmer.dart';
import '../../settings/application/settings_provider.dart';
import '../application/notifications_provider.dart';
import '../domain/alert_item.dart';

class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  (String title, String message, IconData icon, AlertSeverity severity)
      _describeAlert(BuildContext context, AlertItem item) {
    final l10n = context.l10n;
    return switch (item.kind) {
      AlertKind.drySoil => (
          l10n.prefDrySoil,
          '${item.deviceName} · ${l10n.moistureDryStatus}',
          Icons.wb_sunny_outlined,
          AlertSeverity.warning,
        ),
      AlertKind.lowTank => (
          l10n.prefLowTank,
          '${item.deviceName} · ${l10n.tankLowWarning}',
          Icons.propane_tank_outlined,
          AlertSeverity.warning,
        ),
      AlertKind.deviceOffline => (
          l10n.prefDeviceOffline,
          '${item.deviceName} · ${l10n.deviceOffline}',
          Icons.wifi_off_rounded,
          AlertSeverity.critical,
        ),
      AlertKind.sensorFailure => (
          l10n.prefSensorFailure,
          '${item.deviceName} · ADC out of range',
          Icons.error_outline_rounded,
          AlertSeverity.critical,
        ),
    };
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final alertsAsync = ref.watch(alertsControllerProvider);
    final locale =
        ref.watch(settingsProvider).valueOrNull?.localeCode ?? 'en';

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.notificationsTitle),
        actions: [
          TextButton(
            onPressed: () async {
              await ref.read(alertsControllerProvider.notifier).markAllRead();
              if (context.mounted) {
                context.showAppSnackBar(l10n.allMarkedRead);
              }
            },
            style: TextButton.styleFrom(minimumSize: const Size(48, 48)),
            child: Text(l10n.markAllRead),
          ),
          IconButton(
            constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
            onPressed: () => context.push('/notification-preferences'),
            icon: const Icon(Icons.tune_rounded),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => ref.read(alertsControllerProvider.notifier).refresh(),
        child: alertsAsync.when(
          loading: () => const LoadingShimmer(itemCount: 5),
          error: (_, __) => ErrorState(
            title: l10n.genericErrorTitle,
            description: l10n.genericErrorDesc,
            onRetry: () =>
                ref.read(alertsControllerProvider.notifier).refresh(),
          ),
          data: (alerts) {
            if (alerts.isEmpty) {
              return EmptyState(
                icon: Icons.notifications_none_rounded,
                title: l10n.notificationsEmptyTitle,
                description: l10n.notificationsEmptyDesc,
              );
            }

            return ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
              itemCount: alerts.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final item = alerts[index];
                final (title, message, icon, severity) =
                    _describeAlert(context, item);

                return AlertTile(
                  title: title,
                  message: message,
                  timestampLabel:
                      AppFormatters.formatDateTime(item.timestamp, locale),
                  icon: icon,
                  severity: severity,
                  isRead: item.isRead,
                  onTap: () => ref
                      .read(alertsControllerProvider.notifier)
                      .markRead(item.id),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
