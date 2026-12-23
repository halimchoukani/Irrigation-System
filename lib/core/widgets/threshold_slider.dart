import 'package:flutter/material.dart';
import '../extensions/context_extensions.dart';

class ThresholdSlider extends StatelessWidget {
  const ThresholdSlider({
    super.key,
    required this.startThreshold,
    required this.stopThreshold,
    required this.onChanged,
  });

  final int startThreshold;
  final int stopThreshold;
  final void Function(int start, int stop) onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.irrigationColors;
    final startRatio = startThreshold / 100.0;
    final optimalRatio = (stopThreshold - startThreshold).clamp(0, 100) / 100.0;
    final wetRatio = (100 - stopThreshold).clamp(0, 100) / 100.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: SizedBox(
            height: 14,
            child: Row(
              children: [
                if (startRatio > 0)
                  Expanded(
                    flex: (startRatio * 100).round().clamp(1, 100),
                    child: Container(color: colors.moistureDry),
                  ),
                if (optimalRatio > 0)
                  Expanded(
                    flex: (optimalRatio * 100).round().clamp(1, 100),
                    child: Container(color: colors.moistureOptimal),
                  ),
                if (wetRatio > 0)
                  Expanded(
                    flex: (wetRatio * 100).round().clamp(1, 100),
                    child: Container(color: colors.moistureWet),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '${context.l10n.zoneDry} < $startThreshold%',
              style: context.textTheme.bodySmall?.copyWith(
                color: colors.moistureDry,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              '${context.l10n.zoneOptimal} $startThreshold–$stopThreshold%',
              style: context.textTheme.bodySmall?.copyWith(
                color: colors.moistureOptimal,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              '${context.l10n.zoneWet} > $stopThreshold%',
              style: context.textTheme.bodySmall?.copyWith(
                color: colors.moistureWet,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        RangeSlider(
          values: RangeValues(startThreshold.toDouble(), stopThreshold.toDouble()),
          min: 10,
          max: 90,
          divisions: 80,
          labels: RangeLabels('$startThreshold%', '$stopThreshold%'),
          onChanged: (values) {
            final start = values.start.round();
            final stop = values.end.round();
            if (stop - start >= 10) {
              onChanged(start, stop);
            }
          },
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              context.l10n.startWateringBelow(startThreshold),
              style: context.textTheme.bodyMedium,
            ),
            Text(
              context.l10n.stopWateringAbove(stopThreshold),
              style: context.textTheme.bodyMedium,
            ),
          ],
        ),
      ],
    );
  }
}
