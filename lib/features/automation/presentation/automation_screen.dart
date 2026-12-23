import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/error_state.dart';
import '../../../core/widgets/loading_shimmer.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../core/widgets/schedule_tile.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/widgets/threshold_slider.dart';
import '../../devices/application/devices_provider.dart';
import '../application/automation_provider.dart';
import '../domain/automation_config.dart';

class AutomationScreen extends ConsumerStatefulWidget {
  const AutomationScreen({super.key});

  @override
  ConsumerState<AutomationScreen> createState() => _AutomationScreenState();
}

class _AutomationScreenState extends ConsumerState<AutomationScreen> {
  int _calStep = 0; // 0: dry, 1: wet, 2: done
  int? _capturedDry;
  int? _capturedWet;
  bool _capturing = false;

  String _dayName(BuildContext context, int day) {
    final l10n = context.l10n;
    return switch (day) {
      1 => l10n.dayMon,
      2 => l10n.dayTue,
      3 => l10n.dayWed,
      4 => l10n.dayThu,
      5 => l10n.dayFri,
      6 => l10n.daySat,
      _ => l10n.daySun,
    };
  }

  Future<void> _openScheduleSheet(
    BuildContext context,
    String deviceId, {
    WateringSchedule? existing,
  }) async {
    var time = TimeOfDay(
      hour: existing?.hour ?? 7,
      minute: existing?.minute ?? 0,
    );
    var days = List<int>.from(existing?.weekdays ?? [1, 3, 5]);
    var duration = existing?.durationMinutes ?? 10;

    final saved = await showModalBottomSheet<WateringSchedule>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetCtx) {
        return StatefulBuilder(
          builder: (ctx, setSheetState) {
            final l10n = ctx.l10n;
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      existing == null ? l10n.addSchedule : l10n.editSchedule,
                      style: ctx.textTheme.titleLarge,
                    ),
                    const SizedBox(height: 16),
                    AppCard(
                      onTap: () async {
                        final picked = await showTimePicker(
                          context: ctx,
                          initialTime: time,
                        );
                        if (picked != null) {
                          setSheetState(() => time = picked);
                        }
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(time.format(ctx), style: ctx.textTheme.headlineMedium),
                          const Icon(Icons.access_time_rounded),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: List.generate(7, (i) {
                        final day = i + 1;
                        final selected = days.contains(day);
                        return FilterChip(
                          label: Text(_dayName(ctx, day)),
                          selected: selected,
                          onSelected: (on) {
                            setSheetState(() {
                              if (on) {
                                days = [...days, day]..sort();
                              } else if (days.length > 1) {
                                days = days.where((d) => d != day).toList();
                              }
                            });
                          },
                        );
                      }),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(l10n.manualDurationLabel),
                        Text(
                          l10n.minutesShort(duration),
                          style: ctx.textTheme.titleMedium,
                        ),
                      ],
                    ),
                    Slider(
                      value: duration.toDouble(),
                      min: 1,
                      max: 30,
                      divisions: 29,
                      onChanged: (v) =>
                          setSheetState(() => duration = v.round()),
                    ),
                    const SizedBox(height: 12),
                    PrimaryButton(
                      label: l10n.save,
                      onPressed: () {
                        Navigator.of(ctx).pop(
                          WateringSchedule(
                            id: existing?.id ??
                                'sch_${DateTime.now().millisecondsSinceEpoch}',
                            hour: time.hour,
                            minute: time.minute,
                            weekdays: days,
                            durationMinutes: duration,
                            enabled: existing?.enabled ?? true,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );

    if (saved != null) {
      ref
          .read(automationControllerProvider(deviceId).notifier)
          .upsertSchedule(saved);
    }
  }

  Future<void> _captureCalibration(String deviceId, bool isDry) async {
    setState(() => _capturing = true);
    final adc = await ref
        .read(automationControllerProvider(deviceId).notifier)
        .captureAdc(isDry: isDry);
    if (!mounted) return;
    setState(() {
      _capturing = false;
      if (isDry) {
        _capturedDry = adc;
        _calStep = 1;
      } else {
        _capturedWet = adc;
        _calStep = 2;
        ref
            .read(automationControllerProvider(deviceId).notifier)
            .applyCalibration(
              dryAdc: _capturedDry ?? 3150,
              wetAdc: adc,
            );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final device = ref.watch(selectedDeviceProvider);
    if (device == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.automationTitle)),
        body: EmptyState(
          icon: Icons.schedule_rounded,
          title: l10n.devicesEmptyTitle,
          description: l10n.devicesEmptyDesc,
          actionLabel: l10n.addDevice,
          onAction: () => context.push('/add-device'),
        ),
      );
    }

    final autoAsync = ref.watch(automationControllerProvider(device.id));

    return Scaffold(
      appBar: AppBar(title: Text(l10n.automationTitle)),
      body: autoAsync.when(
        loading: () => const LoadingShimmer(itemCount: 4),
        error: (_, __) => ErrorState(
          title: l10n.genericErrorTitle,
          description: l10n.genericErrorDesc,
          onRetry: () =>
              ref.invalidate(automationControllerProvider(device.id)),
        ),
        data: (autoState) {
          final config = autoState.draft;
          final notifier =
              ref.read(automationControllerProvider(device.id).notifier);

          return Stack(
            children: [
              ListView(
                padding: EdgeInsets.fromLTRB(
                  16,
                  12,
                  16,
                  autoState.hasUnsavedChanges ? 96 : 24,
                ),
                children: [
                  SectionHeader(title: l10n.thresholdsSection),
                  const SizedBox(height: 8),
                  AppCard(
                    child: ThresholdSlider(
                      startThreshold: config.startThreshold,
                      stopThreshold: config.stopThreshold,
                      onChanged: notifier.updateThresholds,
                    ),
                  ),
                  const SizedBox(height: 20),
                  SectionHeader(
                    title: l10n.schedulesSection,
                    actionLabel: l10n.addSchedule,
                    onAction: () => _openScheduleSheet(context, device.id),
                  ),
                  const SizedBox(height: 8),
                  if (config.schedules.isEmpty)
                    AppCard(
                      child: EmptyState(
                        icon: Icons.event_busy_rounded,
                        title: l10n.noSchedulesTitle,
                        description: l10n.noSchedulesDesc,
                        actionLabel: l10n.addSchedule,
                        onAction: () => _openScheduleSheet(context, device.id),
                      ),
                    )
                  else
                    for (final s in config.schedules) ...[
                      Dismissible(
                        key: ValueKey(s.id),
                        direction: DismissDirection.endToStart,
                        background: Container(
                          alignment: AlignmentDirectional.centerEnd,
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          decoration: BoxDecoration(
                            color: context.colorScheme.error,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Icon(
                            Icons.delete_outline_rounded,
                            color: context.colorScheme.onError,
                          ),
                        ),
                        onDismissed: (_) {
                          final removed = notifier.deleteSchedule(s.id);
                          if (removed != null) {
                            context.showAppSnackBar(
                              l10n.scheduleDeleted,
                              action: SnackBarAction(
                                label: l10n.undo,
                                onPressed: () =>
                                    notifier.restoreSchedule(removed),
                              ),
                            );
                          }
                        },
                        child: ScheduleTile(
                          timeLabel:
                              '${s.hour.toString().padLeft(2, '0')}:${s.minute.toString().padLeft(2, '0')}',
                          durationMinutes: s.durationMinutes,
                          dayLabels: s.weekdays
                              .map((d) => _dayName(context, d))
                              .toList(),
                          enabled: s.enabled,
                          onToggle: (v) => notifier.toggleSchedule(s.id, v),
                          onTap: () => _openScheduleSheet(
                            context,
                            device.id,
                            existing: s,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                    ],
                  const SizedBox(height: 12),
                  SectionHeader(title: l10n.safetySection),
                  const SizedBox(height: 8),
                  AppCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              l10n.maxPumpRuntimeLabel,
                              style: context.textTheme.titleMedium,
                            ),
                            Text(
                              l10n.minutesShort(config.maxPumpRuntimeMinutes),
                              style: context.textTheme.titleMedium?.copyWith(
                                color: context.colorScheme.primary,
                              ),
                            ),
                          ],
                        ),
                        Slider(
                          value: config.maxPumpRuntimeMinutes.toDouble(),
                          min: 5,
                          max: 45,
                          divisions: 8,
                          onChanged: (v) =>
                              notifier.updateMaxRuntime(v.round()),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  SectionHeader(title: l10n.calibrationSection),
                  const SizedBox(height: 8),
                  AppCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.calibrationDesc,
                          style: context.textTheme.bodyMedium?.copyWith(
                            color: context.colorScheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 16),
                        if (_calStep == 0) ...[
                          Text(
                            l10n.calStepDryTitle,
                            style: context.textTheme.titleMedium,
                          ),
                          const SizedBox(height: 4),
                          Text(l10n.calStepDryDesc),
                          const SizedBox(height: 14),
                          PrimaryButton(
                            label: l10n.captureReading,
                            isLoading: _capturing,
                            onPressed: () =>
                                _captureCalibration(device.id, true),
                          ),
                        ] else if (_calStep == 1) ...[
                          if (_capturedDry != null)
                            Text(
                              l10n.rawAdcValue(_capturedDry!),
                              style: context.textTheme.bodyMedium?.copyWith(
                                color: context.colorScheme.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          const SizedBox(height: 8),
                          Text(
                            l10n.calStepWetTitle,
                            style: context.textTheme.titleMedium,
                          ),
                          const SizedBox(height: 4),
                          Text(l10n.calStepWetDesc),
                          const SizedBox(height: 14),
                          PrimaryButton(
                            label: l10n.captureReading,
                            isLoading: _capturing,
                            onPressed: () =>
                                _captureCalibration(device.id, false),
                          ),
                        ] else ...[
                          Row(
                            children: [
                              Icon(
                                Icons.check_circle_rounded,
                                color: context.colorScheme.primary,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  l10n.calibrationSuccess(
                                    _capturedDry ?? config.calibration.dryAdc,
                                    _capturedWet ?? config.calibration.wetAdc,
                                  ),
                                  style: context.textTheme.bodyMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          OutlinedButton(
                            onPressed: () => setState(() => _calStep = 0),
                            child: Text(l10n.recalibrate),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
              if (autoState.hasUnsavedChanges)
                Positioned(
                  left: 16,
                  right: 16,
                  bottom: 16,
                  child: Material(
                    elevation: 6,
                    borderRadius: BorderRadius.circular(18),
                    color: context.colorScheme.surface,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: context.colorScheme.primary),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              l10n.unsavedChangesPrompt,
                              style: context.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          FilledButton(
                            onPressed: autoState.isSaving
                                ? null
                                : () async {
                                    await notifier.saveChanges();
                                    if (context.mounted) {
                                      context.showAppSnackBar(
                                        l10n.automationSaved,
                                      );
                                    }
                                  },
                            child: autoState.isSaving
                                ? const SizedBox(
                                    width: 18,
                                    height: 18,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  )
                                : Text(l10n.saveChanges),
                          ),
                        ],
                      ),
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
