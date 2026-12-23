import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/error_state.dart';
import '../../../core/widgets/history_chart.dart';
import '../../../core/widgets/loading_shimmer.dart';
import '../../../core/widgets/metric_card.dart';
import '../../../core/widgets/moisture_gauge.dart';
import '../../../core/widgets/offline_banner.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/widgets/status_chip.dart';
import '../../../core/widgets/tank_level_bar.dart';
import '../../automation/application/automation_provider.dart';
import '../../control/application/control_provider.dart';
import '../../devices/application/devices_provider.dart';
import '../../devices/domain/device.dart';
import '../../history/application/history_provider.dart';
import '../../history/domain/history_data.dart';
import '../../notifications/application/notifications_provider.dart';
import '../../settings/application/settings_provider.dart';
import '../application/dashboard_provider.dart';
import '../domain/sensor_reading.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final devicesAsync = ref.watch(devicesProvider);
    final selectedDevice = ref.watch(selectedDeviceProvider);
    final unreadCount = ref.watch(unreadAlertsCountProvider);
    final settings = ref.watch(settingsProvider).valueOrNull;
    final unit = settings?.temperatureUnit ?? TemperatureUnit.celsius;

    return Scaffold(
      appBar: AppBar(
        title: devicesAsync.maybeWhen(
          data: (devices) {
            if (devices.isEmpty || selectedDevice == null) {
              return Text(l10n.navDashboard);
            }
            return PopupMenuButton<String>(
              initialValue: selectedDevice.id,
              onSelected: (id) {
                if (id == '_all') {
                  context.push('/devices');
                } else {
                  ref.read(selectedDeviceIdProvider.notifier).state = id;
                }
              },
              itemBuilder: (_) => [
                for (final d in devices)
                  PopupMenuItem(
                    value: d.id,
                    child: Row(
                      children: [
                        Icon(
                          d.isOnline
                              ? Icons.wifi_rounded
                              : Icons.wifi_off_rounded,
                          size: 18,
                          color: d.isOnline
                              ? context.irrigationColors.online
                              : context.irrigationColors.offline,
                        ),
                        const SizedBox(width: 8),
                        Text(d.name),
                      ],
                    ),
                  ),
                const PopupMenuDivider(),
                PopupMenuItem(
                  value: '_all',
                  child: Text(l10n.allDevices),
                ),
              ],
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(
                    child: Text(
                      selectedDevice.name,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Icon(Icons.keyboard_arrow_down_rounded),
                ],
              ),
            );
          },
          orElse: () => Text(l10n.navDashboard),
        ),
        actions: [
          if (selectedDevice != null)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: StatusChip(
                kind: selectedDevice.isOnline
                    ? StatusChipKind.online
                    : StatusChipKind.offline,
                label: selectedDevice.isOnline
                    ? l10n.deviceOnline
                    : l10n.deviceOffline,
              ),
            ),
          IconButton(
            constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
            onPressed: () => context.push('/notifications'),
            icon: Badge(
              isLabelVisible: unreadCount > 0,
              label: Text('$unreadCount'),
              child: const Icon(Icons.notifications_outlined),
            ),
          ),
        ],
      ),
      body: devicesAsync.when(
        loading: () => const LoadingShimmer(showHero: true, itemCount: 4),
        error: (_, __) => ErrorState(
          title: l10n.genericErrorTitle,
          description: l10n.genericErrorDesc,
          onRetry: () => ref.read(devicesProvider.notifier).refresh(),
        ),
        data: (devices) {
          if (devices.isEmpty || selectedDevice == null) {
            return EmptyState(
              icon: Icons.developer_board_rounded,
              title: l10n.devicesEmptyTitle,
              description: l10n.devicesEmptyDesc,
              actionLabel: l10n.addDevice,
              onAction: () => context.push('/add-device'),
            );
          }

          return _DeviceDashboardBody(
            device: selectedDevice,
            unit: unit,
          );
        },
      ),
    );
  }
}

class _DeviceDashboardBody extends ConsumerWidget {
  const _DeviceDashboardBody({
    required this.device,
    required this.unit,
  });

  final IrrigationDevice device;
  final TemperatureUnit unit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final readingAsync = ref.watch(deviceReadingStreamProvider(device.id));
    final pumpAsync = ref.watch(pumpControllerProvider(device.id));
    final automation =
        ref.watch(automationControllerProvider(device.id)).valueOrNull?.draft;
    final startThreshold =
        automation?.startThreshold ?? AppConstants.defaultStartThreshold;
    final stopThreshold =
        automation?.stopThreshold ?? AppConstants.defaultStopThreshold;

    final history24h = ref.watch(
      historyBundleProvider(
        (deviceId: device.id, range: HistoryRange.h24),
      ),
    );

    return RefreshIndicator(
      onRefresh: () async {
        ref.invalidate(deviceReadingStreamProvider(device.id));
        ref.invalidate(pumpControllerProvider(device.id));
        await Future<void>.delayed(const Duration(milliseconds: 500));
      },
      child: readingAsync.when(
        loading: () => const LoadingShimmer(showHero: true, itemCount: 4),
        error: (_, __) => ErrorState(
          title: l10n.genericErrorTitle,
          description: l10n.genericErrorDesc,
          onRetry: () => ref.invalidate(deviceReadingStreamProvider(device.id)),
        ),
        data: (reading) {
          final pumpState = pumpAsync.valueOrNull;
          final pumpIsOn = pumpState?.isOn ?? reading.pumpOn;
          final pumpPending = pumpState?.isPending ?? false;
          final mode = pumpState?.mode ?? reading.mode;

          final statusSentence = reading.moisturePercent < startThreshold
              ? l10n.moistureDryStatus
              : reading.moisturePercent <= stopThreshold
                  ? l10n.moistureOptimalStatus
                  : l10n.moistureWetStatus;

          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
            physics: const AlwaysScrollableScrollPhysics(),
            children: [
              if (!device.isOnline) ...[
                const OfflineBanner(),
                const SizedBox(height: 16),
              ],
              AppCard(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 24,
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          l10n.soilMoisture,
                          style: context.textTheme.titleMedium,
                        ),
                        StatusChip(
                          kind: pumpPending
                              ? StatusChipKind.pending
                              : pumpIsOn
                                  ? StatusChipKind.pumpOn
                                  : StatusChipKind.pumpOff,
                          label: pumpPending
                              ? l10n.pumpPending
                              : pumpIsOn
                                  ? l10n.pumpOn
                                  : l10n.pumpOff,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    MoistureGauge(
                      moisturePercent: reading.moisturePercent,
                      startThreshold: startThreshold,
                      stopThreshold: stopThreshold,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      statusSentence,
                      style: context.textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.25,
                children: [
                  MetricCard(
                    label: l10n.temperature,
                    value: AppFormatters.formatTemperature(
                      reading.temperatureC,
                      unit: unit,
                    ),
                    icon: Icons.thermostat_rounded,
                    accentColor: context.irrigationColors.moistureDry,
                  ),
                  MetricCard(
                    label: l10n.humidity,
                    value: '${reading.humidityPercent.round()}%',
                    icon: Icons.water_outlined,
                    accentColor: context.colorScheme.secondary,
                  ),
                  MetricCard(
                    label: l10n.tankLevel,
                    value: '${reading.tankLevelPercent.round()}%',
                    icon: Icons.propane_tank_outlined,
                    accentColor: reading.tankLevelPercent < 20
                        ? context.irrigationColors.warning
                        : context.irrigationColors.waterBlue,
                    footer: TankLevelBar(levelPercent: reading.tankLevelPercent),
                  ),
                  MetricCard(
                    label: l10n.pumpStatus,
                    value: pumpPending
                        ? l10n.pumpPending
                        : pumpIsOn
                            ? l10n.pumpOn
                            : l10n.pumpOff,
                    icon: pumpIsOn
                        ? Icons.water_drop_rounded
                        : Icons.power_settings_new_rounded,
                    accentColor: pumpIsOn
                        ? context.irrigationColors.waterBlue
                        : context.irrigationColors.offline,
                    onTap: () => context.push('/pump-control/${device.id}'),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              SectionHeader(
                title: l10n.quickActions,
                actionLabel: l10n.pumpControlTitle,
                onAction: () => context.push('/pump-control/${device.id}'),
              ),
              const SizedBox(height: 8),
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            l10n.pumpToggleLabel,
                            style: context.textTheme.titleMedium,
                          ),
                        ),
                        if (pumpPending)
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 12),
                            child: SizedBox(
                              width: 22,
                              height: 22,
                              child: CircularProgressIndicator(strokeWidth: 2.5),
                            ),
                          )
                        else
                          Switch(
                            value: pumpIsOn,
                            onChanged: (!device.isOnline ||
                                    mode == IrrigationMode.auto)
                                ? null
                                : (_) async {
                                    final next = await ref
                                        .read(pumpControllerProvider(device.id)
                                            .notifier)
                                        .togglePump();
                                    if (context.mounted) {
                                      context.showAppSnackBar(
                                        next
                                            ? l10n.pumpStartedSnackbar
                                            : l10n.pumpStoppedSnackbar,
                                      );
                                    }
                                  },
                          ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    SegmentedButton<IrrigationMode>(
                      segments: [
                        ButtonSegment(
                          value: IrrigationMode.auto,
                          label: Text(l10n.modeAuto),
                          icon: const Icon(Icons.auto_mode_rounded),
                        ),
                        ButtonSegment(
                          value: IrrigationMode.manual,
                          label: Text(l10n.modeManual),
                          icon: const Icon(Icons.touch_app_outlined),
                        ),
                      ],
                      selected: {mode},
                      onSelectionChanged: !device.isOnline
                          ? null
                          : (selection) {
                              ref
                                  .read(pumpControllerProvider(device.id)
                                      .notifier)
                                  .setMode(selection.first);
                            },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              SectionHeader(
                title: l10n.moisture24hPreview,
                actionLabel: l10n.viewFullHistory,
                onAction: () => context.go('/history'),
              ),
              const SizedBox(height: 8),
              AppCard(
                onTap: () => context.go('/history'),
                child: history24h.when(
                  loading: () => const SizedBox(
                    height: 100,
                    child: Center(child: CircularProgressIndicator()),
                  ),
                  error: (_, __) => Text(l10n.genericErrorTitle),
                  data: (bundle) => HistoryChart(
                    compact: true,
                    points: [
                      for (var i = 0; i < bundle.points.length; i++)
                        ChartSeriesPoint(
                          index: i.toDouble(),
                          value: bundle.points[i].moisturePercent,
                        ),
                    ],
                    lineColor: context.colorScheme.primary,
                    unitSuffix: '%',
                    thresholdValue: startThreshold.toDouble(),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
