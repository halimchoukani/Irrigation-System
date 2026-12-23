import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/confirm_dialog.dart';
import '../../../core/widgets/error_state.dart';
import '../../../core/widgets/loading_shimmer.dart';
import '../../../core/widgets/pump_button.dart';
import '../../../core/widgets/status_chip.dart';
import '../../dashboard/domain/sensor_reading.dart';
import '../application/control_provider.dart';

class PumpControlScreen extends ConsumerStatefulWidget {
  const PumpControlScreen({super.key, required this.deviceId});

  final String deviceId;

  @override
  ConsumerState<PumpControlScreen> createState() => _PumpControlScreenState();
}

class _PumpControlScreenState extends ConsumerState<PumpControlScreen> {
  Timer? _countdownTimer;
  Duration _remaining = Duration.zero;

  @override
  void initState() {
    super.initState();
    _countdownTimer = Timer.periodic(
      const Duration(seconds: 1),
      (_) => _tickCountdown(),
    );
  }

  void _tickCountdown() {
    final pumpState =
        ref.read(pumpControllerProvider(widget.deviceId)).valueOrNull;
    if (pumpState == null || !pumpState.isOn || pumpState.startedAt == null) {
      if (_remaining != Duration.zero && mounted) {
        setState(() => _remaining = Duration.zero);
      }
      return;
    }

    final limitMinutes = pumpState.manualDurationMinutes
        .clamp(1, pumpState.maxRuntimeMinutes);
    final endAt = pumpState.startedAt!.add(Duration(minutes: limitMinutes));
    final diff = endAt.difference(DateTime.now());
    if (mounted) {
      setState(() => _remaining = diff.isNegative ? Duration.zero : diff);
    }
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    super.dispose();
  }

  Future<void> _handlePumpTap(
    BuildContext context, {
    required bool isCurrentlyOn,
    required int durationMinutes,
  }) async {
    final l10n = context.l10n;
    if (!isCurrentlyOn &&
        durationMinutes >= AppConstants.longManualRunThresholdMinutes) {
      final confirmed = await ConfirmDialog.show(
        context,
        title: l10n.longRunConfirmTitle,
        message: l10n.longRunConfirmDesc(durationMinutes),
        confirmLabel: l10n.startPump,
      );
      if (!confirmed || !context.mounted) return;
    }

    final resultOn = await ref
        .read(pumpControllerProvider(widget.deviceId).notifier)
        .togglePump(overrideMinutes: durationMinutes);
    if (context.mounted) {
      context.showAppSnackBar(
        resultOn ? l10n.pumpStartedSnackbar : l10n.pumpStoppedSnackbar,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final pumpAsync = ref.watch(pumpControllerProvider(widget.deviceId));

    return Scaffold(
      appBar: AppBar(title: Text(l10n.pumpControlTitle)),
      body: pumpAsync.when(
        loading: () => const LoadingShimmer(itemCount: 3),
        error: (_, __) => ErrorState(
          title: l10n.genericErrorTitle,
          description: l10n.genericErrorDesc,
          onRetry: () =>
              ref.invalidate(pumpControllerProvider(widget.deviceId)),
        ),
        data: (pump) {
          final isAuto = pump.mode == IrrigationMode.auto;

          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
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
                      selected: {pump.mode},
                      onSelectionChanged: pump.isPending
                          ? null
                          : (selection) => ref
                              .read(pumpControllerProvider(widget.deviceId)
                                  .notifier)
                              .setMode(selection.first),
                    ),
                    if (isAuto) ...[
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: context.colorScheme.surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.info_outline_rounded,
                              size: 20,
                              color: context.colorScheme.onSurfaceVariant,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                l10n.pumpDisabledAutoNotice,
                                style: context.textTheme.bodyMedium,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 28),
              Center(
                child: PumpButton(
                  isOn: pump.isOn,
                  isPending: pump.isPending,
                  isDisabled: isAuto,
                  onPressed: () => _handlePumpTap(
                    context,
                    isCurrentlyOn: pump.isOn,
                    durationMinutes: pump.manualDurationMinutes,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Center(
                child: Text(
                  pump.isPending
                      ? l10n.pumpCommandPending
                      : pump.isOn
                          ? l10n.pumpTapToStop
                          : l10n.pumpTapToStart,
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
              if (pump.isOn) ...[
                const SizedBox(height: 14),
                Center(
                  child: StatusChip(
                    kind: StatusChipKind.pumpOn,
                    label: l10n.remainingRuntime(
                      AppFormatters.formatCountdown(_remaining),
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 28),
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          l10n.manualDurationLabel,
                          style: context.textTheme.titleMedium,
                        ),
                        Text(
                          l10n.minutesShort(pump.manualDurationMinutes),
                          style: context.textTheme.titleMedium?.copyWith(
                            color: context.colorScheme.primary,
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Slider(
                      value: pump.manualDurationMinutes.toDouble(),
                      min: 1,
                      max: 30,
                      divisions: 29,
                      label: l10n.minutesShort(pump.manualDurationMinutes),
                      onChanged: isAuto || pump.isOn
                          ? null
                          : (val) => ref
                              .read(pumpControllerProvider(widget.deviceId)
                                  .notifier)
                              .setDuration(val.round()),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(
                          Icons.shield_outlined,
                          size: 18,
                          color: context.irrigationColors.moistureDry,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          l10n.safetyLimitLabel(pump.maxRuntimeMinutes),
                          style: context.textTheme.bodyMedium?.copyWith(
                            color: context.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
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
