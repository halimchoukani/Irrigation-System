import 'package:flutter/material.dart';
import '../extensions/context_extensions.dart';

class PumpButton extends StatefulWidget {
  const PumpButton({
    super.key,
    required this.isOn,
    required this.isPending,
    required this.isDisabled,
    required this.onPressed,
    this.size = 180,
  });

  final bool isOn;
  final bool isPending;
  final bool isDisabled;
  final VoidCallback onPressed;
  final double size;

  @override
  State<PumpButton> createState() => _PumpButtonState();
}

class _PumpButtonState extends State<PumpButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );
    if (widget.isOn) _pulseController.repeat(reverse: true);
  }

  @override
  void didUpdateWidget(covariant PumpButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isOn && !_pulseController.isAnimating) {
      _pulseController.repeat(reverse: true);
    } else if (!widget.isOn && _pulseController.isAnimating) {
      _pulseController.stop();
      _pulseController.value = 0;
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.irrigationColors;
    final activeColor = widget.isDisabled
        ? context.colorScheme.onSurfaceVariant.withValues(alpha: 0.35)
        : widget.isOn
            ? colors.waterBlue
            : context.colorScheme.primary;

    final statusLabel = widget.isPending
        ? context.l10n.pumpPending
        : widget.isOn
            ? context.l10n.pumpOn
            : context.l10n.pumpOff;

    return Semantics(
      button: true,
      enabled: !widget.isDisabled && !widget.isPending,
      label: statusLabel,
      child: AnimatedBuilder(
        animation: _pulseController,
        builder: (context, child) {
          final glowSpread = widget.isOn ? 6 + (_pulseController.value * 12) : 0.0;
          return Container(
            width: widget.size,
            height: widget.size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: widget.isOn
                  ? [
                      BoxShadow(
                        color: colors.waterBlue.withValues(alpha: 0.28),
                        blurRadius: 24 + glowSpread,
                        spreadRadius: glowSpread * 0.4,
                      ),
                    ]
                  : null,
            ),
            child: child,
          );
        },
        child: Material(
          color: widget.isOn
              ? colors.waterBlue
              : context.colorScheme.surface,
          shape: CircleBorder(
            side: BorderSide(
              color: activeColor,
              width: widget.isOn ? 0 : 4,
            ),
          ),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: (widget.isDisabled || widget.isPending)
                ? null
                : widget.onPressed,
            child: Center(
              child: widget.isPending
                  ? SizedBox(
                      width: 44,
                      height: 44,
                      child: CircularProgressIndicator(
                        strokeWidth: 3.5,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          widget.isOn ? Colors.white : activeColor,
                        ),
                      ),
                    )
                  : Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          widget.isOn
                              ? Icons.water_drop_rounded
                              : Icons.power_settings_new_rounded,
                          size: 48,
                          color: widget.isOn ? Colors.white : activeColor,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          statusLabel,
                          style: context.textTheme.titleMedium?.copyWith(
                            color: widget.isOn ? Colors.white : activeColor,
                          ),
                        ),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
