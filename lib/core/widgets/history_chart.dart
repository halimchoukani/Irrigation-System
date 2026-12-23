import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../extensions/context_extensions.dart';

class ChartSeriesPoint {
  const ChartSeriesPoint({required this.index, required this.value});
  final double index;
  final double value;
}

class HistoryChart extends StatelessWidget {
  const HistoryChart({
    super.key,
    required this.points,
    required this.lineColor,
    required this.unitSuffix,
    this.thresholdValue,
    this.minY = 0,
    this.maxY = 100,
    this.compact = false,
  });

  final List<ChartSeriesPoint> points;
  final Color lineColor;
  final String unitSuffix;
  final double? thresholdValue;
  final double minY;
  final double maxY;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    if (points.isEmpty) {
      return const SizedBox.shrink();
    }

    final spots = points.map((p) => FlSpot(p.index, p.value)).toList();

    return SizedBox(
      height: compact ? 100 : 220,
      child: LineChart(
        LineChartData(
          minY: minY,
          maxY: maxY,
          gridData: FlGridData(
            show: !compact,
            drawVerticalLine: false,
            getDrawingHorizontalLine: (_) => FlLine(
              color: context.colorScheme.outlineVariant,
              strokeWidth: 1,
            ),
          ),
          titlesData: FlTitlesData(
            show: !compact,
            topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            bottomTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 38,
                getTitlesWidget: (value, _) => Text(
                  '${value.round()}$unitSuffix',
                  style: context.textTheme.bodySmall?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ),
          ),
          borderData: FlBorderData(show: false),
          extraLinesData: thresholdValue != null
              ? ExtraLinesData(
                  horizontalLines: [
                    HorizontalLine(
                      y: thresholdValue!,
                      color: context.irrigationColors.moistureDry,
                      strokeWidth: 1.5,
                      dashArray: [6, 4],
                    ),
                  ],
                )
              : const ExtraLinesData(),
          lineTouchData: LineTouchData(
            enabled: !compact,
            touchTooltipData: LineTouchTooltipData(
              getTooltipItems: (touchedSpots) => touchedSpots
                  .map(
                    (spot) => LineTooltipItem(
                      '${spot.y.toStringAsFixed(1)}$unitSuffix',
                      TextStyle(
                        color: context.colorScheme.onPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          lineBarsData: [
            LineChartBarData(
              spots: spots,
              isCurved: true,
              color: lineColor,
              barWidth: compact ? 2.5 : 3,
              dotData: const FlDotData(show: false),
              belowBarData: BarAreaData(
                show: true,
                color: lineColor.withValues(alpha: 0.14),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
