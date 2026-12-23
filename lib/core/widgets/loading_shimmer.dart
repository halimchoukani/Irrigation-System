import 'package:flutter/material.dart';
import '../constants/app_constants.dart';
import '../extensions/context_extensions.dart';

class LoadingShimmer extends StatefulWidget {
  const LoadingShimmer({
    super.key,
    this.itemCount = 4,
    this.showHero = false,
  });

  final int itemCount;
  final bool showHero;

  @override
  State<LoadingShimmer> createState() => _LoadingShimmerState();
}

class _LoadingShimmerState extends State<LoadingShimmer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final base = context.colorScheme.surfaceContainerHighest;
        final highlight = context.colorScheme.surface;
        final color = Color.lerp(base, highlight, _controller.value * 0.6)!;

        return ListView(
          padding: const EdgeInsets.all(16),
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            if (widget.showHero) ...[
              Container(
                height: 240,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(AppConstants.cardRadius),
                ),
              ),
              const SizedBox(height: 16),
            ],
            for (var i = 0; i < widget.itemCount; i++) ...[
              Container(
                height: 92,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(AppConstants.cardRadius),
                ),
              ),
              const SizedBox(height: 12),
            ],
          ],
        );
      },
    );
  }
}
