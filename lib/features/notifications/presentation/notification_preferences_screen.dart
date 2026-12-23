import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/error_state.dart';
import '../../../core/widgets/loading_shimmer.dart';
import '../application/notifications_provider.dart';

class NotificationPreferencesScreen extends ConsumerWidget {
  const NotificationPreferencesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final prefsAsync = ref.watch(notificationPreferencesProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.notificationPreferencesTitle)),
      body: prefsAsync.when(
        loading: () => const LoadingShimmer(itemCount: 3),
        error: (_, __) => ErrorState(
          title: l10n.genericErrorTitle,
          description: l10n.genericErrorDesc,
          onRetry: () => ref.invalidate(notificationPreferencesProvider),
        ),
        data: (prefs) {
          final notifier =
              ref.read(notificationPreferencesProvider.notifier);

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              AppCard(
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    SwitchListTile(
                      title: Text(l10n.prefDrySoil),
                      value: prefs.drySoilEnabled,
                      onChanged: (v) => notifier.updatePrefs(
                        prefs.copyWith(drySoilEnabled: v),
                      ),
                    ),
                    const Divider(height: 1),
                    SwitchListTile(
                      title: Text(l10n.prefLowTank),
                      value: prefs.lowTankEnabled,
                      onChanged: (v) => notifier.updatePrefs(
                        prefs.copyWith(lowTankEnabled: v),
                      ),
                    ),
                    const Divider(height: 1),
                    SwitchListTile(
                      title: Text(l10n.prefDeviceOffline),
                      value: prefs.deviceOfflineEnabled,
                      onChanged: (v) => notifier.updatePrefs(
                        prefs.copyWith(deviceOfflineEnabled: v),
                      ),
                    ),
                    const Divider(height: 1),
                    SwitchListTile(
                      title: Text(l10n.prefSensorFailure),
                      value: prefs.sensorFailureEnabled,
                      onChanged: (v) => notifier.updatePrefs(
                        prefs.copyWith(sensorFailureEnabled: v),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.offlineTimeoutLabel,
                      style: context.textTheme.titleMedium,
                    ),
                    const SizedBox(height: 12),
                    SegmentedButton<int>(
                      segments: [
                        ButtonSegment(
                          value: 5,
                          label: Text(l10n.minutesShort(5)),
                        ),
                        ButtonSegment(
                          value: 15,
                          label: Text(l10n.minutesShort(15)),
                        ),
                        ButtonSegment(
                          value: 30,
                          label: Text(l10n.minutesShort(30)),
                        ),
                      ],
                      selected: {prefs.offlineTimeoutMinutes},
                      onSelectionChanged: (sel) async {
                        await notifier.updatePrefs(
                          prefs.copyWith(offlineTimeoutMinutes: sel.first),
                        );
                        if (context.mounted) {
                          context.showAppSnackBar(l10n.preferencesSaved);
                        }
                      },
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
