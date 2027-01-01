import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/confirm_dialog.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/error_state.dart';
import '../../../core/widgets/loading_shimmer.dart';
import '../../../core/widgets/status_chip.dart';
import '../application/devices_provider.dart';
import '../domain/device.dart';

class DevicesScreen extends ConsumerWidget {
  const DevicesScreen({super.key});

  IconData _plantIcon(PlantIconType type) => switch (type) {
        PlantIconType.tomato => Icons.local_florist_rounded,
        PlantIconType.leaf => Icons.eco_rounded,
        PlantIconType.sprout => Icons.spa_rounded,
        PlantIconType.flower => Icons.yard_rounded,
        PlantIconType.tree => Icons.park_rounded,
      };

  Future<void> _showRenameDialog(
    BuildContext context,
    WidgetRef ref,
    IrrigationDevice device,
  ) async {
    final controller = TextEditingController(text: device.name);
    final newName = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(context.l10n.renameDeviceTitle),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: InputDecoration(labelText: context.l10n.deviceNameLabel),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            style: TextButton.styleFrom(minimumSize: const Size(48, 48)),
            child: Text(context.l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(controller.text.trim()),
            style: FilledButton.styleFrom(minimumSize: const Size(48, 48)),
            child: Text(context.l10n.save),
          ),
        ],
      ),
    );
    controller.dispose();

    if (newName != null && newName.isNotEmpty && context.mounted) {
      await ref.read(devicesProvider.notifier).renameDevice(device.id, newName);
      if (context.mounted) {
        context.showAppSnackBar(context.l10n.deviceRenamed(newName));
      }
    }
  }

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    IrrigationDevice device,
  ) async {
    final ok = await ConfirmDialog.show(
      context,
      title: context.l10n.deleteDeviceTitle,
      message: context.l10n.deleteDeviceMessage(device.name),
      confirmLabel: context.l10n.delete,
      isDestructive: true,
    );
    if (ok && context.mounted) {
      await ref.read(devicesProvider.notifier).deleteDevice(device.id);
      if (context.mounted) {
        context.showAppSnackBar(context.l10n.deviceDeleted(device.name));
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final devicesAsync = ref.watch(devicesProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.myDevicesTitle),
        actions: [
          IconButton(
            constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
            tooltip: 'ESP32 Bluetooth',
            onPressed: () => context.push('/bluetooth'),
            icon: const Icon(Icons.bluetooth_rounded),
          ),
          IconButton(
            constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
            onPressed: () => context.push('/notifications'),
            icon: const Icon(Icons.notifications_outlined),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/add-device'),
        icon: const Icon(Icons.add_rounded),
        label: Text(l10n.addDevice),
      ),
      body: RefreshIndicator(
        onRefresh: () => ref.read(devicesProvider.notifier).refresh(),
        child: devicesAsync.when(
          loading: () => const LoadingShimmer(itemCount: 3),
          error: (_, __) => ErrorState(
            title: l10n.genericErrorTitle,
            description: l10n.genericErrorDesc,
            onRetry: () => ref.read(devicesProvider.notifier).refresh(),
          ),
          data: (devices) {
            if (devices.isEmpty) {
              return EmptyState(
                icon: Icons.developer_board_rounded,
                title: l10n.devicesEmptyTitle,
                description: l10n.devicesEmptyDesc,
                actionLabel: l10n.addDevice,
                onAction: () => context.push('/add-device'),
              );
            }

            return ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
              itemCount: devices.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final device = devices[index];
                final minsAgo =
                    DateTime.now().difference(device.lastSeen).inMinutes;
                final lastSeenLabel = device.isOnline
                    ? l10n.lastSeenJustNow
                    : l10n.lastSeenMinutes(minsAgo < 1 ? 1 : minsAgo);

                return Dismissible(
                  key: ValueKey(device.id),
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
                  confirmDismiss: (_) async {
                    await _confirmDelete(context, ref, device);
                    return false;
                  },
                  child: AppCard(
                    onTap: () {
                      ref.read(selectedDeviceIdProvider.notifier).state =
                          device.id;
                      context.go('/dashboard');
                    },
                    onLongPress: () => showModalBottomSheet<void>(
                      context: context,
                      shape: const RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.vertical(top: Radius.circular(24)),
                      ),
                      builder: (sheetCtx) => SafeArea(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ListTile(
                              minVerticalPadding: 14,
                              leading: const Icon(Icons.edit_outlined),
                              title: Text(l10n.rename),
                              onTap: () {
                                Navigator.of(sheetCtx).pop();
                                _showRenameDialog(context, ref, device);
                              },
                            ),
                            ListTile(
                              minVerticalPadding: 14,
                              leading: Icon(
                                Icons.delete_outline_rounded,
                                color: context.colorScheme.error,
                              ),
                              title: Text(
                                l10n.delete,
                                style: TextStyle(
                                  color: context.colorScheme.error,
                                ),
                              ),
                              onTap: () {
                                Navigator.of(sheetCtx).pop();
                                _confirmDelete(context, ref, device);
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 52,
                          height: 52,
                          decoration: BoxDecoration(
                            color: context.colorScheme.primary
                                .withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Icon(
                            _plantIcon(device.plantType),
                            color: context.colorScheme.primary,
                            size: 28,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                device.name,
                                style: context.textTheme.titleMedium,
                              ),
                              const SizedBox(height: 6),
                              Wrap(
                                spacing: 8,
                                runSpacing: 6,
                                children: [
                                  StatusChip(
                                    kind: device.isOnline
                                        ? StatusChipKind.online
                                        : StatusChipKind.offline,
                                    label: device.isOnline
                                        ? l10n.deviceOnline
                                        : l10n.deviceOffline,
                                    subtitle: lastSeenLabel,
                                  ),
                                  StatusChip(
                                    kind: device.pumpOn
                                        ? StatusChipKind.pumpOn
                                        : StatusChipKind.pumpOff,
                                    label: device.pumpOn
                                        ? l10n.pumpOn
                                        : l10n.pumpOff,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              '${device.moisturePercent.round()}%',
                              style: context.textTheme.headlineMedium?.copyWith(
                                fontFeatures: const [
                                  FontFeature.tabularFigures(),
                                ],
                              ),
                            ),
                            Text(
                              l10n.soilMoisture,
                              style: context.textTheme.bodySmall?.copyWith(
                                color: context.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
