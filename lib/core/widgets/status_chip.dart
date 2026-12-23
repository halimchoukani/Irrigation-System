import 'package:flutter/material.dart';
import '../extensions/context_extensions.dart';

enum StatusChipKind { online, offline, pumpOn, pumpOff, pending }

class StatusChip extends StatelessWidget {
  const StatusChip({
    super.key,
    required this.kind,
    required this.label,
    this.subtitle,
  });

  final StatusChipKind kind;
  final String label;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final semantic = context.irrigationColors;
    final (Color color, IconData icon) = switch (kind) {
      StatusChipKind.online => (semantic.online, Icons.wifi_rounded),
      StatusChipKind.offline => (semantic.offline, Icons.wifi_off_rounded),
      StatusChipKind.pumpOn => (semantic.waterBlue, Icons.water_drop_rounded),
      StatusChipKind.pumpOff => (semantic.offline, Icons.pause_circle_outline),
      StatusChipKind.pending => (semantic.moistureDry, Icons.sync_rounded),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 6),
          Text(
            subtitle == null ? label : '$label · $subtitle',
            style: context.textTheme.bodySmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
