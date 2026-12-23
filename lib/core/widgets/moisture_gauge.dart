import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../extensions/context_extensions.dart';

class MoistureGauge extends StatelessWidget {
  const MoistureGauge({
    super.key,
    required this.moisturePercent,
    required this.startThreshold,
    required this.stopThreshold,
    this.size = 210,
  });

  final double moisturePercent;
  final int startThreshold;
  final int stopThreshold;
  final double size;

  @override
  Widget build(BuildContext context) {
    final colors = context.irrigationColors;
    final clamped = moisturePercent.clamp(0.0, 100.0);

    final (Color zoneColor, String zoneLabel) = clamped < startThreshold
        ? (colors.moistureDry, context.l10n.zoneDry)
        : clamped <= stopThreshold
            ? (colors.moistureOptimal, context.l10n.zoneOptimal)
            : (colors.moistureWet, context.l10n.zoneWet);

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: clamped),
      duration: const Duration(milliseconds: 550),
      curve: Curves.easeOutCubic,
      builder: (context, animatedValue, _) {
        return SizedBox(
          width: size,
          height: size,
          child: CustomPaint(
            painter: _MoistureGaugePainter(
              progress: animatedValue / 100.0,
              activeColor: zoneColor,
              trackColor: context.colorScheme.surfaceContainerHighest,
            ),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '${animatedValue.round()}%',
                    style: context.textTheme.displayMedium?.copyWith(
                      color: context.colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    zoneLabel,
                    style: context.textTheme.labelLarge?.copyWith(
                      color: zoneColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _MoistureGaugePainter extends CustomPainter {
  const _MoistureGaugePainter({
    required this.progress,
    required this.activeColor,
    required this.trackColor,
  });

  final double progress;
  final Color activeColor;
  final Color trackColor;

  @override
  void paint(Canvas canvas, Size size) {
    const strokeWidth = 16.0;
    const startAngle = math.pi * 0.75;
    const sweepTotal = math.pi * 1.5;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = (math.min(size.width, size.height) - strokeWidth) / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final activePaint = Paint()
      ..color = activeColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(rect, startAngle, sweepTotal, false, trackPaint);
    canvas.drawArc(
      rect,
      startAngle,
      sweepTotal * progress.clamp(0.0, 1.0),
      false,
      activePaint,
    );
  }

  @override
  bool shouldRepaint(covariant _MoistureGaugePainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.activeColor != activeColor ||
        oldDelegate.trackColor != trackColor;
  }
}
