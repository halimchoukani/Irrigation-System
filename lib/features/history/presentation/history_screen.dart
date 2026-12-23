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
import '../../../core/widgets/section_header.dart';
import '../../automation/application/automation_provider.dart';
import '../../devices/application/devices_provider.dart';
import '../../settings/application/settings_provider.dart';
import '../application/history_provider.dart';
import '../domain/history_data.dart';

class HistoryScreen extends ConsumerWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final device = ref.watch(selectedDeviceProvider);
    final range = ref.watch(historyRangeProvider);
    final series = ref.watch(historySeriesProvider);
    final settings = ref.watch(settingsProvider).valueOrNull;
    final unit = settings?.temperatureUnit ?? TemperatureUnit.celsius;
    final locale = settings?.localeCode ?? 'en';

    if (device == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.historyTitle)),
        body: EmptyState(
          icon: Icons.show_chart_rounded,
          title: l10n.devicesEmptyTitle,
          description: l10n.devicesEmptyDesc,
          actionLabel: l10n.addDevice,
          onAction: () => context.push('/add-device'),
        ),
      );
    }

    final historyAsync = ref.watch(
      historyBundleProvider((deviceId: device.id, range: range)),
    );
    final startThreshold = ref
            .watch(automationControllerProvider(device.id))
            .valueOrNull
            ?.draft
            .startThreshold ??
        AppConstants.defaultStartThreshold;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.historyTitle),
        actions: [
          historyAsync.maybeWhen(
            data: (bundle) => TextButton.icon(
              onPressed: () => context.showAppSnackBar(
                l10n.csvExportedSnackbar(bundle.points.length),
              ),
              style: TextButton.styleFrom(minimumSize: const Size(48, 48)),
              icon: const Icon(Icons.download_outlined, size: 18),
              label: Text(l10n.exportCsv),
            ),
            orElse: () => const SizedBox.shrink(),
          ),
        ],
      ),
      body: historyAsync.when(
        loading: () => const LoadingShimmer(showHero: true, itemCount: 3),
        error: (_, __) => ErrorState(
          title: l10n.genericErrorTitle,
          description: l10n.genericErrorDesc,
          onRetry: () => ref.invalidate(
            historyBundleProvider((deviceId: device.id, range: range)),
          ),
        ),
        data: (bundle) {
          if (bundle.points.isEmpty) {
            return EmptyState(
              icon: Icons.timeline_rounded,
              title: l10n.historyEmptyTitle,
              description: l10n.historyEmptyDesc,
            );
          }

          final (Color lineColor, String suffix, double minY, double maxY) =
              switch (series) {
            HistorySeries.moisture => (
                context.colorScheme.primary,
                '%',
                0.0,
                100.0,
              ),
            HistorySeries.temperature => (
                context.irrigationColors.moistureDry,
                unit == TemperatureUnit.fahrenheit ? '°F' : '°C',
                unit == TemperatureUnit.fahrenheit ? 50.0 : 10.0,
                unit == TemperatureUnit.fahrenheit ? 110.0 : 45.0,
              ),
            HistorySeries.humidity => (
                context.irrigationColors.waterBlue,
                '%',
                0.0,
                100.0,
              ),
          };

          final chartPoints = [
            for (var i = 0; i < bundle.points.length; i++)
              ChartSeriesPoint(
                index: i.toDouble(),
                value: switch (series) {
                  HistorySeries.moisture => bundle.points[i].moisturePercent,
                  HistorySeries.temperature =>
                    AppFormatters.convertTemperatureValue(
                      bundle.points[i].temperatureC,
                      unit: unit,
                    ),
                  HistorySeries.humidity => bundle.points[i].humidityPercent,
                },
              ),
          ];

          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
            children: [
              SegmentedButton<HistoryRange>(
                segments: [
                  ButtonSegment(
                    value: HistoryRange.h24,
                    label: Text(l10n.range24h),
                  ),
                  ButtonSegment(
                    value: HistoryRange.d7,
                    label: Text(l10n.range7d),
                  ),
                  ButtonSegment(
                    value: HistoryRange.d30,
                    label: Text(l10n.range30d),
                  ),
                ],
                selected: {range},
                onSelectionChanged: (sel) =>
                    ref.read(historyRangeProvider.notifier).state = sel.first,
              ),
              const SizedBox(height: 12),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    ChoiceChip(
                      label: Text(l10n.soilMoisture),
                      selected: series == HistorySeries.moisture,
                      onSelected: (_) => ref
                          .read(historySeriesProvider.notifier)
                          .state = HistorySeries.moisture,
                    ),
                    const SizedBox(width: 8),
                    ChoiceChip(
                      label: Text(l10n.temperature),
                      selected: series == HistorySeries.temperature,
                      onSelected: (_) => ref
                          .read(historySeriesProvider.notifier)
                          .state = HistorySeries.temperature,
                    ),
                    const SizedBox(width: 8),
                    ChoiceChip(
                      label: Text(l10n.humidity),
                      selected: series == HistorySeries.humidity,
                      onSelected: (_) => ref
                          .read(historySeriesProvider.notifier)
                          .state = HistorySeries.humidity,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    HistoryChart(
                      points: chartPoints,
                      lineColor: lineColor,
                      unitSuffix: suffix,
                      minY: minY,
                      maxY: maxY,
                      thresholdValue: series == HistorySeries.moisture
                          ? startThreshold.toDouble()
                          : null,
                    ),
                    if (series == HistorySeries.moisture) ...[
                      const SizedBox(height: 8),
                      Text(
                        '--- ${l10n.thresholdLineLabel}: $startThreshold%',
                        style: context.textTheme.bodySmall?.copyWith(
                          color: context.irrigationColors.moistureDry,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 20),
              SectionHeader(title: l10n.pumpActivityLog),
              const SizedBox(height: 8),
              for (final log in bundle.pumpLogs) ...[
                AppCard(
                  child: Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: context.irrigationColors.waterBlue
                              .withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          Icons.water_drop_rounded,
                          color: context.irrigationColors.waterBlue,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              AppFormatters.formatDateTime(
                                log.startedAt,
                                locale,
                              ),
                              style: context.textTheme.titleMedium?.copyWith(
                                fontSize: 15,
                              ),
                            ),
                            Text(
                              l10n.minutesShort(log.durationMinutes),
                              style: context.textTheme.bodySmall?.copyWith(
                                color: context.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Chip(
                        label: Text(
                          switch (log.trigger) {
                            PumpTrigger.auto => l10n.triggerAuto,
                            PumpTrigger.manual => l10n.triggerManual,
                            PumpTrigger.schedule => l10n.triggerSchedule,
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
              ],
            ],
          );
        },
      ),
    );
  }
}
