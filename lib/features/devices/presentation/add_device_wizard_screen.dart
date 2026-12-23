import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/error_state.dart';
import '../../../core/widgets/primary_button.dart';
import '../application/devices_provider.dart';
import '../domain/device.dart';

class AddDeviceWizardScreen extends ConsumerStatefulWidget {
  const AddDeviceWizardScreen({super.key});

  @override
  ConsumerState<AddDeviceWizardScreen> createState() =>
      _AddDeviceWizardScreenState();
}

class _AddDeviceWizardScreenState extends ConsumerState<AddDeviceWizardScreen>
    with SingleTickerProviderStateMixin {
  int _step = 0; // 0: BLE scan, 1: Wi-Fi, 2: Connecting, 3: Success
  late final AnimationController _radarController;

  bool _scanningBle = false;
  String? _stepError;
  List<DiscoveredBleDevice> _foundBle = [];
  DiscoveredBleDevice? _selectedBle;

  List<String> _wifiNetworks = [];
  String? _selectedSsid;
  final _wifiPasswordController = TextEditingController();

  String _progressKey = 'ble_handshake';
  StreamSubscription<String>? _provisionSub;

  final _deviceNameController = TextEditingController(text: 'Herb Terrace');
  PlantIconType _selectedPlant = PlantIconType.leaf;
  bool _savingFinal = false;

  @override
  void initState() {
    super.initState();
    _radarController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat();
    _startBleScan();
  }

  @override
  void dispose() {
    _radarController.dispose();
    _provisionSub?.cancel();
    _wifiPasswordController.dispose();
    _deviceNameController.dispose();
    super.dispose();
  }

  Future<void> _startBleScan() async {
    setState(() {
      _scanningBle = true;
      _stepError = null;
      _foundBle = [];
    });
    try {
      final devices = await ref.read(deviceRepositoryProvider).scanBleDevices();
      if (!mounted) return;
      setState(() {
        _foundBle = devices;
        _scanningBle = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _scanningBle = false;
        _stepError = context.l10n.bleScanFailed;
      });
    }
  }

  Future<void> _goToWifiStep(DiscoveredBleDevice device) async {
    setState(() {
      _selectedBle = device;
      _step = 1;
      _stepError = null;
    });
    try {
      final networks =
          await ref.read(deviceRepositoryProvider).scanWifiNetworks();
      if (!mounted) return;
      setState(() {
        _wifiNetworks = networks;
        _selectedSsid = networks.isNotEmpty ? networks.first : null;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _stepError = context.l10n.genericErrorDesc);
    }
  }

  void _startProvisioning() {
    if (_selectedBle == null || _selectedSsid == null) return;
    setState(() {
      _step = 2;
      _stepError = null;
      _progressKey = 'ble_handshake';
    });

    _provisionSub?.cancel();
    _provisionSub = ref
        .read(deviceRepositoryProvider)
        .provisionDevice(
          bleDevice: _selectedBle!,
          ssid: _selectedSsid!,
          wifiPassword: _wifiPasswordController.text,
        )
        .listen(
          (status) {
            if (mounted) setState(() => _progressKey = status);
          },
          onError: (_) {
            if (mounted) {
              setState(() => _stepError = context.l10n.provisioningFailed);
            }
          },
          onDone: () {
            if (mounted && _stepError == null) {
              setState(() => _step = 3);
            }
          },
        );
  }

  Future<void> _finishWizard() async {
    if (_deviceNameController.text.trim().isEmpty) return;
    setState(() => _savingFinal = true);
    await ref.read(devicesProvider.notifier).addProvisionedDevice(
          name: _deviceNameController.text,
          plantType: _selectedPlant,
        );
    if (mounted) {
      context.go('/dashboard');
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.addDevice),
      ),
      body: SafeArea(
        child: Column(
          children: [
            LinearProgressIndicator(
              value: (_step + 1) / 4,
              minHeight: 4,
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: switch (_step) {
                  0 => _buildBleStep(context),
                  1 => _buildWifiStep(context),
                  2 => _buildConnectingStep(context),
                  _ => _buildSuccessStep(context),
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBleStep(BuildContext context) {
    final l10n = context.l10n;
    if (_stepError != null) {
      return ErrorState(
        title: l10n.wizardStepScanTitle,
        description: _stepError!,
        onRetry: _startBleScan,
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.wizardStepScanTitle, style: context.textTheme.headlineMedium),
        const SizedBox(height: 8),
        Text(
          l10n.wizardStepScanDesc,
          style: context.textTheme.bodyMedium?.copyWith(
            color: context.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 24),
        Center(
          child: SizedBox(
            width: 140,
            height: 140,
            child: AnimatedBuilder(
              animation: _radarController,
              builder: (context, _) {
                return Stack(
                  alignment: Alignment.center,
                  children: [
                    if (_scanningBle)
                      Transform.scale(
                        scale: 0.6 + (_radarController.value * 0.7),
                        child: Opacity(
                          opacity: 1.0 - _radarController.value,
                          child: Container(
                            width: 120,
                            height: 120,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: context.colorScheme.primary,
                                width: 3,
                              ),
                            ),
                          ),
                        ),
                      ),
                    Container(
                      width: 72,
                      height: 72,
                      decoration: BoxDecoration(
                        color: context.colorScheme.primary.withValues(alpha: 0.14),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.bluetooth_searching_rounded,
                        size: 36,
                        color: context.colorScheme.primary,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
        const SizedBox(height: 12),
        if (_scanningBle)
          Text(
            l10n.scanningBle,
            textAlign: TextAlign.center,
            style: context.textTheme.bodyMedium,
          ),
        const SizedBox(height: 16),
        Expanded(
          child: ListView.separated(
            itemCount: _foundBle.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (context, idx) {
              final d = _foundBle[idx];
              return AppCard(
                onTap: () => _goToWifiStep(d),
                child: Row(
                  children: [
                    Icon(
                      Icons.developer_board_rounded,
                      color: context.colorScheme.primary,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            d.advertisedName,
                            style: context.textTheme.titleMedium,
                          ),
                          Text(
                            '${d.macAddress} · ${l10n.signalStrength(d.rssi)}',
                            style: context.textTheme.bodySmall?.copyWith(
                              color: context.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right_rounded),
                  ],
                ),
              );
            },
          ),
        ),
        OutlinedButton.icon(
          onPressed: _scanningBle ? null : _startBleScan,
          icon: const Icon(Icons.refresh_rounded),
          label: Text(l10n.scanAgain),
        ),
      ],
    );
  }

  Widget _buildWifiStep(BuildContext context) {
    final l10n = context.l10n;
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.wizardStepWifiTitle, style: context.textTheme.headlineMedium),
          const SizedBox(height: 8),
          Text(
            l10n.wizardStepWifiDesc,
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 24),
          DropdownButtonFormField<String>(
            initialValue: _selectedSsid,
            decoration: InputDecoration(
              labelText: l10n.wifiSsidLabel,
              prefixIcon: const Icon(Icons.wifi_rounded),
            ),
            items: _wifiNetworks
                .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                .toList(),
            onChanged: (v) => setState(() => _selectedSsid = v),
          ),
          const SizedBox(height: 16),
          AppTextField(
            controller: _wifiPasswordController,
            label: l10n.wifiPasswordLabel,
            prefixIcon: Icons.lock_outline_rounded,
            isPassword: true,
          ),
          const SizedBox(height: 28),
          PrimaryButton(
            label: l10n.wifiConnectButton,
            onPressed: _selectedSsid == null ? null : _startProvisioning,
          ),
          const SizedBox(height: 12),
          TextButton(
            onPressed: () => setState(() => _step = 0),
            style: TextButton.styleFrom(minimumSize: const Size(48, 48)),
            child: Text(l10n.back),
          ),
        ],
      ),
    );
  }

  Widget _buildConnectingStep(BuildContext context) {
    final l10n = context.l10n;
    if (_stepError != null) {
      return ErrorState(
        title: l10n.wizardStepConnectingTitle,
        description: _stepError!,
        onRetry: () => setState(() {
          _stepError = null;
          _step = 1;
        }),
      );
    }

    final statusText = switch (_progressKey) {
      'wifi_credentials' => l10n.connectingWifiStep,
      'telemetry_check' => l10n.connectingCloudStep,
      _ => l10n.connectingBleStep,
    };

    return Center(
      child: AppCard(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(
              width: 56,
              height: 56,
              child: CircularProgressIndicator(strokeWidth: 4),
            ),
            const SizedBox(height: 24),
            Text(
              l10n.wizardStepConnectingTitle,
              style: context.textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            Text(
              statusText,
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSuccessStep(BuildContext context) {
    final l10n = context.l10n;
    const icons = [
      (PlantIconType.leaf, Icons.eco_rounded),
      (PlantIconType.tomato, Icons.local_florist_rounded),
      (PlantIconType.sprout, Icons.spa_rounded),
      (PlantIconType.flower, Icons.yard_rounded),
      (PlantIconType.tree, Icons.park_rounded),
    ];

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: context.colorScheme.primary.withValues(alpha: 0.14),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.check_circle_rounded,
                size: 46,
                color: context.colorScheme.primary,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            l10n.wizardStepSuccessTitle,
            style: context.textTheme.headlineMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            l10n.wizardStepSuccessDesc,
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          AppTextField(
            controller: _deviceNameController,
            label: l10n.deviceNameLabel,
            prefixIcon: Icons.label_outline_rounded,
          ),
          const SizedBox(height: 20),
          Text(l10n.plantTypeLabel, style: context.textTheme.titleMedium),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: icons.map((item) {
              final selected = item.$1 == _selectedPlant;
              return InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: () => setState(() => _selectedPlant = item.$1),
                child: Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: selected
                        ? context.colorScheme.primary.withValues(alpha: 0.16)
                        : context.colorScheme.surface,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: selected
                          ? context.colorScheme.primary
                          : context.colorScheme.outlineVariant,
                      width: selected ? 2 : 1,
                    ),
                  ),
                  child: Icon(
                    item.$2,
                    color: selected
                        ? context.colorScheme.primary
                        : context.colorScheme.onSurfaceVariant,
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 28),
          PrimaryButton(
            label: l10n.finishSetup,
            isLoading: _savingFinal,
            onPressed: _finishWizard,
          ),
        ],
      ),
    );
  }
}
