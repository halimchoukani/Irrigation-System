import 'package:flutter/material.dart';
import '../extensions/context_extensions.dart';
import 'app_card.dart';

enum AlertSeverity { info, warning, critical }

class AlertTile extends StatelessWidget {
  const AlertTile({
    super.key,
    required this.title,
    required this.message,
    required this.timestampLabel,
    required this.icon,
    required this.severity,
    required this.isRead,
    this.onTap,
  });

  final String title;
  final String message;
  final String timestampLabel;
  final IconData icon;
  final AlertSeverity severity;
  final bool isRead;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.irrigationColors;
    final tint = switch (severity) {
      AlertSeverity.info => colors.waterBlue,
      AlertSeverity.warning => colors.moistureDry,
      AlertSeverity.critical => colors.warning,
    };

    return AppCard(
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: tint.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: tint, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: context.textTheme.titleMedium?.copyWith(
                          fontSize: 16,
                          fontWeight: isRead ? FontWeight.w500 : FontWeight.w700,
                        ),
                      ),
                    ),
                    if (!isRead)
                      Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: context.colorScheme.primary,
                          shape: BoxShape.circle,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  message,
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  timestampLabel,
                  style: context.textTheme.bodySmall?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
