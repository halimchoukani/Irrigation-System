import 'package:flutter/material.dart';
import '../extensions/context_extensions.dart';

class TankLevelBar extends StatelessWidget {
  const TankLevelBar({
    super.key,
    required this.levelPercent,
    this.height = 10,
  });

  final double levelPercent;
  final double height;

  @override
  Widget build(BuildContext context) {
    final clamped = (levelPercent / 100.0).clamp(0.0, 1.0);
    final colors = context.irrigationColors;
    final barColor = levelPercent < 20 ? colors.warning : colors.waterBlue;

    return ClipRRect(
      borderRadius: BorderRadius.circular(height),
      child: Container(
        height: height,
        width: double.infinity,
        color: context.colorScheme.surfaceContainerHighest,
        child: TweenAnimationBuilder<double>(
          tween: Tween<double>(begin: 0, end: clamped),
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeOutCubic,
          builder: (context, value, _) {
            return FractionallySizedBox(
              alignment: AlignmentDirectional.centerStart,
              widthFactor: value,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: barColor,
                  borderRadius: BorderRadius.circular(height),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
