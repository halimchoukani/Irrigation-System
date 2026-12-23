import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/confirm_dialog.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../core/widgets/section_header.dart';
import '../../auth/application/auth_controller.dart';
import '../application/settings_provider.dart';
import '../domain/app_settings.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  Future<void> _showEditProfileDialog(
    BuildContext context,
    WidgetRef ref, {
    required String currentName,
    required String currentEmail,
  }) async {
    final nameController = TextEditingController(text: currentName);
    final emailController = TextEditingController(text: currentEmail);

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(context.l10n.editProfile),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(labelText: context.l10n.fullNameLabel),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: emailController,
              decoration: InputDecoration(labelText: context.l10n.emailLabel),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(context.l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(context.l10n.save),
          ),
        ],
      ),
    );

    if (saved == true && context.mounted) {
      await ref.read(authControllerProvider.notifier).updateProfile(
            name: nameController.text,
            email: emailController.text,
          );
      if (context.mounted) {
        context.showAppSnackBar(context.l10n.profileUpdated);
      }
    }

    nameController.dispose();
    emailController.dispose();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final user = ref.watch(authControllerProvider).valueOrNull;
    final settings =
        ref.watch(settingsProvider).valueOrNull ?? const AppSettings();
    final settingsNotifier = ref.read(settingsProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        children: [
          AppCard(
            child: Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor:
                      context.colorScheme.primary.withValues(alpha: 0.14),
                  child: Text(
                    (user?.name.isNotEmpty == true ? user!.name[0] : 'G')
                        .toUpperCase(),
                    style: context.textTheme.titleLarge?.copyWith(
                      color: context.colorScheme.primary,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        user?.name ?? 'Grower',
                        style: context.textTheme.titleMedium,
                      ),
                      Text(
                        user?.email ?? '',
                        style: context.textTheme.bodyMedium?.copyWith(
                          color: context.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                OutlinedButton(
                  onPressed: () => _showEditProfileDialog(
                    context,
                    ref,
                    currentName: user?.name ?? '',
                    currentEmail: user?.email ?? '',
                  ),
                  child: Text(l10n.editProfile),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          SectionHeader(title: l10n.appearanceSection),
          const SizedBox(height: 8),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.themeLabel, style: context.textTheme.titleMedium),
                const SizedBox(height: 10),
                SegmentedButton<ThemeMode>(
                  segments: [
                    ButtonSegment(
                      value: ThemeMode.light,
                      label: Text(l10n.themeLight),
                    ),
                    ButtonSegment(
                      value: ThemeMode.dark,
                      label: Text(l10n.themeDark),
                    ),
                    ButtonSegment(
                      value: ThemeMode.system,
                      label: Text(l10n.themeSystem),
                    ),
                  ],
                  selected: {settings.themeMode},
                  onSelectionChanged: (s) =>
                      settingsNotifier.setThemeMode(s.first),
                ),
                const SizedBox(height: 18),
                Text(l10n.languageLabel, style: context.textTheme.titleMedium),
                const SizedBox(height: 10),
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(value: 'en', label: Text('EN')),
                    ButtonSegment(value: 'fr', label: Text('FR')),
                    ButtonSegment(value: 'ar', label: Text('AR')),
                  ],
                  selected: {settings.localeCode},
                  onSelectionChanged: (s) =>
                      settingsNotifier.setLocaleCode(s.first),
                ),
                const SizedBox(height: 18),
                Text(
                  l10n.temperatureUnitLabel,
                  style: context.textTheme.titleMedium,
                ),
                const SizedBox(height: 10),
                SegmentedButton<TemperatureUnit>(
                  segments: const [
                    ButtonSegment(
                      value: TemperatureUnit.celsius,
                      label: Text('°C'),
                    ),
                    ButtonSegment(
                      value: TemperatureUnit.fahrenheit,
                      label: Text('°F'),
                    ),
                  ],
                  selected: {settings.temperatureUnit},
                  onSelectionChanged: (s) =>
                      settingsNotifier.setTemperatureUnit(s.first),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          SectionHeader(title: l10n.systemSection),
          const SizedBox(height: 8),
          AppCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.developer_board_rounded),
                  title: Text(l10n.manageDevices),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => context.push('/devices'),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.notifications_active_outlined),
                  title: Text(l10n.alertPreferences),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => context.push('/notification-preferences'),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.info_outline_rounded),
                  title: Text(l10n.aboutApp),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => showDialog<void>(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      title: Text(l10n.aboutApp),
                      content: Text(l10n.aboutDesc),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(ctx).pop(),
                          child: Text(l10n.ok),
                        ),
                      ],
                    ),
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.help_outline_rounded),
                  title: Text(l10n.helpSupport),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => showDialog<void>(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      title: Text(l10n.helpSupport),
                      content: Text(l10n.helpDesc),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(ctx).pop(),
                          child: Text(l10n.ok),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          PrimaryButton(
            label: l10n.logoutButton,
            isDestructive: true,
            icon: Icons.logout_rounded,
            onPressed: () async {
              final confirmed = await ConfirmDialog.show(
                context,
                title: l10n.logoutConfirmTitle,
                message: l10n.logoutConfirmDesc,
                confirmLabel: l10n.logoutButton,
                isDestructive: true,
              );
              if (confirmed && context.mounted) {
                await ref.read(authControllerProvider.notifier).signOut();
                if (context.mounted) {
                  context.go('/login');
                }
              }
            },
          ),
        ],
      ),
    );
  }
}
