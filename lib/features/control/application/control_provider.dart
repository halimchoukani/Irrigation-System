import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/config/backend_config.dart';
import '../../../core/services/backend_providers.dart';
import '../../dashboard/application/dashboard_provider.dart';
import '../../dashboard/domain/sensor_reading.dart';
import '../data/live_control_repository.dart';
import '../data/mock_control_repository.dart';
import '../domain/control_repository.dart';
import '../domain/pump_command.dart';

final controlRepositoryProvider = Provider<ControlRepository>((ref) {
  if (BackendConfig.useMockData) {
    return MockControlRepository(
      ref.watch(mockSensorRepositoryInstanceProvider),
    );
  }
  return LiveControlRepository(
    rtdb: ref.watch(firebaseRtdbServiceProvider),
    mqtt: ref.watch(mqttServiceProvider),
  );
});

final pumpControllerProvider =
    AsyncNotifierProvider.family<PumpController, PumpState, String>(
  PumpController.new,
);

class PumpController extends FamilyAsyncNotifier<PumpState, String> {
  @override
  Future<PumpState> build(String arg) {
    return ref.read(controlRepositoryProvider).fetchPumpState(arg);
  }

  void setDuration(int minutes) {
    final current = state.valueOrNull;
    if (current == null) return;
    state = AsyncData(current.copyWith(manualDurationMinutes: minutes));
  }

  Future<bool> togglePump({int? overrideMinutes}) async {
    final current = state.valueOrNull;
    if (current == null || current.isPending) return current?.isOn ?? false;
    final targetOn = !current.isOn;
    final duration = overrideMinutes ?? current.manualDurationMinutes;

    state = AsyncData(current.copyWith(isPending: true));
    final updated = await ref.read(controlRepositoryProvider).setPumpPower(
          deviceId: arg,
          turnOn: targetOn,
          durationMinutes: duration,
        );
    state = AsyncData(updated);
    return updated.isOn;
  }

  Future<void> setMode(IrrigationMode mode) async {
    final current = state.valueOrNull;
    if (current == null || current.mode == mode) return;
    state = AsyncData(current.copyWith(isPending: true));
    final updated = await ref
        .read(controlRepositoryProvider)
        .setMode(deviceId: arg, mode: mode);
    state = AsyncData(updated);
  }
}
