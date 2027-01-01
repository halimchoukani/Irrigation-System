import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/extensions/context_extensions.dart';
import '../../../core/services/backend_providers.dart';
import '../../../core/services/esp32_ble_service.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_text_field.dart';
import '../domain/device.dart';

/// Direct Bluetooth Low Energy (BLE) connection screen for an ESP32 device.
class BluetoothConnectionScreen extends ConsumerStatefulWidget {
  const BluetoothConnectionScreen({super.key});

  @override
  ConsumerState<BluetoothConnectionScreen> createState() =>
      _BluetoothConnectionScreenState();
}

class _BluetoothConnectionScreenState
    extends ConsumerState<BluetoothConnectionScreen> {
  bool _scanning = false;
  bool _connecting = false;
  String? _connectingId;
  String? _error;
  List<DiscoveredBleDevice> _devices = const [];
  final List<String> _log = [];
  StreamSubscription<String>? _rawSub;
  final _commandController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _rawSub = ref.read(esp32BleServiceProvider).rawDataStream.listen((line) {
      if (!mounted) return;
      setState(() {
        _log.insert(0, 'RX: $line');
        if (_log.length > 20) _log.removeLast();
      });
    });
    _scan();
  }

  @override
  void dispose() {
    _rawSub?.cancel();
    _commandController.dispose();
    super.dispose();
  }

  Future<void> _scan() async {
    setState(() {
      _scanning = true;
      _error = null;
    });
    try {
      final found = await ref.read(esp32BleServiceProvider).scanForDevices();
      if (!mounted) return;
      setState(() {
        _devices = found;
        _scanning = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _scanning = false;
        _error = e.toString().replaceFirst(RegExp(r'^[A-Za-z]+Error:\s*'), '');
      });
    }
  }

  Future<void> _connect(DiscoveredBleDevice device) async {
    setState(() {
      _connecting = true;
      _connectingId = device.macAddress;
      _error = null;
    });
    try {
      await ref.read(esp32BleServiceProvider).connect(device.macAddress);
      if (!mounted) return;
      context.showAppSnackBar('Connected to ${device.advertisedName}');
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = 'Failed to connect: $e';
      });
    } finally {
      if (mounted) {
        setState(() {
          _connecting = false;
          _connectingId = null;
        });
      }
    }
  }

  Future<void> _disconnect() async {
    await ref.read(esp32BleServiceProvider).disconnect();
    if (!mounted) return;
    context.showAppSnackBar('Bluetooth disconnected');
  }

  Future<void> _sendAction(String action) async {
    final ble = ref.read(esp32BleServiceProvider);
    final payload = <String, dynamic>{'action': action};
    try {
      await ble.sendCommand(payload);
      if (!mounted) return;
      setState(() {
        _log.insert(0, 'TX: {"action":"$action"}');
        if (_log.length > 20) _log.removeLast();
      });
    } catch (e) {
      if (!mounted) return;
      context.showAppSnackBar('Command failed: $e');
    }
  }

  Future<void> _sendCustomCommand() async {
    final text = _commandController.text.trim();
    if (text.isEmpty) return;
    await _sendAction(text);
    _commandController.clear();
  }

  @override
  Widget build(BuildContext context) {
    final ble = ref.watch(esp32BleServiceProvider);
    final status =
        ref.watch(esp32BleStatusProvider).valueOrNull ?? ble.status;
    final isConnected = status == Esp32BleConnectionStatus.connected;

    final statusLabel = switch (status) {
      Esp32BleConnectionStatus.connected => 'Connected',
      Esp32BleConnectionStatus.connecting => 'Connecting...',
      Esp32BleConnectionStatus.error => 'Connection error',
      Esp32BleConnectionStatus.disconnected => 'Disconnected',
    };

    final statusColor = switch (status) {
      Esp32BleConnectionStatus.connected => Colors.green,
      Esp32BleConnectionStatus.connecting => context.colorScheme.primary,
      Esp32BleConnectionStatus.error => context.colorScheme.error,
      Esp32BleConnectionStatus.disconnected =>
        context.colorScheme.onSurfaceVariant,
    };

    return Scaffold(
      appBar: AppBar(
        title: const Text('ESP32 Bluetooth'),
        actions: [
          IconButton(
            tooltip: 'Scan for ESP32',
            onPressed: _scanning ? null : _scan,
            icon: _scanning
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          AppCard(
            child: Row(
              children: [
                Icon(
                  isConnected
                      ? Icons.bluetooth_connected_rounded
                      : Icons.bluetooth_rounded,
                  size: 32,
                  color: statusColor,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isConnected
                            ? (ble.connectedDeviceName ??
                                ble.connectedDeviceId ??
                                'ESP32')
                            : 'No ESP32 connected',
                        style: context.textTheme.titleMedium,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        statusLabel,
                        style: context.textTheme.bodySmall?.copyWith(
                          color: statusColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                if (isConnected)
                  OutlinedButton(
                    onPressed: _disconnect,
                    child: const Text('Disconnect'),
                  ),
              ],
            ),
          ),
          if (_error != null) ...[
            const SizedBox(height: 12),
            AppCard(
              child: Row(
                children: [
                  Icon(
                    Icons.error_outline_rounded,
                    color: context.colorScheme.error,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      _error!,
                      style: context.textTheme.bodyMedium?.copyWith(
                        color: context.colorScheme.error,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
          if (isConnected) ...[
            const SizedBox(height: 16),
            Text(
              'Quick Controls',
              style: context.textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () => _sendAction('pump_on'),
                    icon: const Icon(Icons.water_drop_rounded),
                    label: const Text('Pump ON'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _sendAction('pump_off'),
                    icon: const Icon(Icons.power_settings_new_rounded),
                    label: const Text('Pump OFF'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: AppTextField(
                    controller: _commandController,
                    label: 'Custom action (e.g. status)',
                    prefixIcon: Icons.terminal_rounded,
                  ),
                ),
                const SizedBox(width: 8),
                IconButton.filled(
                  onPressed: _sendCustomCommand,
                  icon: const Icon(Icons.send_rounded),
                ),
              ],
            ),
            if (_log.isNotEmpty) ...[
              const SizedBox(height: 16),
              Text('BLE Log', style: context.textTheme.titleMedium),
              const SizedBox(height: 8),
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: _log
                      .take(8)
                      .map(
                        (line) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 2),
                          child: Text(
                            line,
                            style: context.textTheme.bodySmall?.copyWith(
                              fontFamily: 'monospace',
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),
            ],
          ],
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Nearby Devices',
                  style: context.textTheme.titleMedium,
                ),
              ),
              TextButton.icon(
                onPressed: _scanning ? null : _scan,
                icon: const Icon(Icons.bluetooth_searching_rounded, size: 18),
                label: Text(_scanning ? 'Scanning...' : 'Scan'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (_devices.isEmpty && !_scanning)
            AppCard(
              child: Text(
                'No Bluetooth devices found yet. Make sure your ESP32 is powered on and advertising BLE, then tap Scan.',
                style: context.textTheme.bodyMedium?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                ),
              ),
            )
          else
            ..._devices.map(
              (d) {
                final isThisConnected =
                    isConnected && ble.connectedDeviceId == d.macAddress;
                final isThisConnecting =
                    _connecting && _connectingId == d.macAddress;

                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: AppCard(
                    onTap: (_connecting || isThisConnected)
                        ? null
                        : () => _connect(d),
                    child: Row(
                      children: [
                        Icon(
                          Icons.developer_board_rounded,
                          color: isThisConnected
                              ? Colors.green
                              : context.colorScheme.primary,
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
                                '${d.macAddress} · ${d.rssi} dBm',
                                style: context.textTheme.bodySmall?.copyWith(
                                  color: context.colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (isThisConnecting)
                          const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        else if (isThisConnected)
                          const Icon(Icons.check_circle_rounded,
                              color: Colors.green)
                        else
                          const Text('Connect'),
                      ],
                    ),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}
