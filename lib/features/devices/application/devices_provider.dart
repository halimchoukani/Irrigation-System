import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/config/backend_config.dart';
import '../../../core/services/backend_providers.dart';
import '../data/live_device_repository.dart';
import '../data/mock_device_repository.dart';
import '../domain/device.dart';
import '../domain/device_repository.dart';

final deviceRepositoryProvider = Provider<DeviceRepository>((ref) {
  if (BackendConfig.useMockData) {
    return MockDeviceRepository();
  }
  return LiveDeviceRepository(
    rtdb: ref.watch(firebaseRtdbServiceProvider),
    mqtt: ref.watch(mqttServiceProvider),
    ble: ref.watch(esp32BleServiceProvider),
  );
});

final selectedDeviceIdProvider = StateProvider<String?>(
  (ref) => BackendConfig.useMockData ? 'esp32_garden_01' : BackendConfig.deviceId,
);

final devicesProvider =
    AsyncNotifierProvider<DevicesController, List<IrrigationDevice>>(
  DevicesController.new,
);

final selectedDeviceProvider = Provider<IrrigationDevice?>((ref) {
  final devices = ref.watch(devicesProvider).valueOrNull ?? [];
  if (devices.isEmpty) return null;
  final selectedId = ref.watch(selectedDeviceIdProvider);
  return devices.firstWhere(
    (d) => d.id == selectedId,
    orElse: () => devices.first,
  );
});

class DevicesController extends AsyncNotifier<List<IrrigationDevice>> {
  @override
  Future<List<IrrigationDevice>> build() {
    return ref.read(deviceRepositoryProvider).fetchDevices();
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref.read(deviceRepositoryProvider).fetchDevices(),
    );
  }

  Future<void> renameDevice(String id, String newName) async {
    final updated =
        await ref.read(deviceRepositoryProvider).renameDevice(id, newName);
    final current = state.valueOrNull ?? [];
    state = AsyncData([
      for (final d in current) d.id == id ? updated : d,
    ]);
  }

  Future<void> deleteDevice(String id) async {
    await ref.read(deviceRepositoryProvider).deleteDevice(id);
    final current = state.valueOrNull ?? [];
    final remaining = current.where((d) => d.id != id).toList();
    state = AsyncData(remaining);
    if (ref.read(selectedDeviceIdProvider) == id) {
      ref.read(selectedDeviceIdProvider.notifier).state =
          remaining.isNotEmpty ? remaining.first.id : null;
    }
  }

  Future<IrrigationDevice> addProvisionedDevice({
    required String name,
    required PlantIconType plantType,
  }) async {
    final created = await ref
        .read(deviceRepositoryProvider)
        .registerProvisionedDevice(name: name, plantType: plantType);
    final current = state.valueOrNull ?? [];
    state = AsyncData([...current, created]);
    ref.read(selectedDeviceIdProvider.notifier).state = created.id;
    return created;
  }
}
