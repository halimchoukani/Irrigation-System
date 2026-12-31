import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/config/backend_config.dart';
import '../../../core/services/backend_providers.dart';
import '../data/live_automation_repository.dart';
import '../data/mock_automation_repository.dart';
import '../domain/automation_config.dart';
import '../domain/automation_repository.dart';

final automationRepositoryProvider = Provider<AutomationRepository>((ref) {
  if (BackendConfig.useMockData) {
    return MockAutomationRepository();
  }
  return LiveAutomationRepository(
    rtdb: ref.watch(firebaseRtdbServiceProvider),
    mqtt: ref.watch(mqttServiceProvider),
  );
});

final automationControllerProvider =
    AsyncNotifierProvider.family<AutomationController, AutomationState, String>(
  AutomationController.new,
);

class AutomationState {
  const AutomationState({
    required this.saved,
    required this.draft,
    this.isSaving = false,
  });

  final AutomationConfig saved;
  final AutomationConfig draft;
  final bool isSaving;

  bool get hasUnsavedChanges => saved != draft;

  AutomationState copyWith({
    AutomationConfig? saved,
    AutomationConfig? draft,
    bool? isSaving,
  }) {
    return AutomationState(
      saved: saved ?? this.saved,
      draft: draft ?? this.draft,
      isSaving: isSaving ?? this.isSaving,
    );
  }
}

class AutomationController
    extends FamilyAsyncNotifier<AutomationState, String> {
  @override
  Future<AutomationState> build(String arg) async {
    final config =
        await ref.read(automationRepositoryProvider).fetchConfig(arg);
    return AutomationState(saved: config, draft: config);
  }

  void updateThresholds(int start, int stop) {
    final current = state.valueOrNull;
    if (current == null) return;
    state = AsyncData(
      current.copyWith(
        draft: current.draft.copyWith(
          startThreshold: start,
          stopThreshold: stop,
        ),
      ),
    );
  }

  void updateMaxRuntime(int minutes) {
    final current = state.valueOrNull;
    if (current == null) return;
    state = AsyncData(
      current.copyWith(
        draft: current.draft.copyWith(maxPumpRuntimeMinutes: minutes),
      ),
    );
  }

  void upsertSchedule(WateringSchedule schedule) {
    final current = state.valueOrNull;
    if (current == null) return;
    final list = [...current.draft.schedules];
    final idx = list.indexWhere((s) => s.id == schedule.id);
    if (idx == -1) {
      list.add(schedule);
    } else {
      list[idx] = schedule;
    }
    state = AsyncData(
      current.copyWith(draft: current.draft.copyWith(schedules: list)),
    );
  }

  void toggleSchedule(String id, bool enabled) {
    final current = state.valueOrNull;
    if (current == null) return;
    final list = [
      for (final s in current.draft.schedules)
        s.id == id ? s.copyWith(enabled: enabled) : s,
    ];
    state = AsyncData(
      current.copyWith(draft: current.draft.copyWith(schedules: list)),
    );
  }

  WateringSchedule? deleteSchedule(String id) {
    final current = state.valueOrNull;
    if (current == null) return null;
    final removed = current.draft.schedules.firstWhere((s) => s.id == id);
    final list = current.draft.schedules.where((s) => s.id != id).toList();
    state = AsyncData(
      current.copyWith(draft: current.draft.copyWith(schedules: list)),
    );
    return removed;
  }

  void restoreSchedule(WateringSchedule schedule) {
    upsertSchedule(schedule);
  }

  Future<int> captureAdc({required bool isDry}) {
    return ref
        .read(automationRepositoryProvider)
        .captureCalibrationAdc(isDry: isDry);
  }

  void applyCalibration({required int dryAdc, required int wetAdc}) {
    final current = state.valueOrNull;
    if (current == null) return;
    state = AsyncData(
      current.copyWith(
        draft: current.draft.copyWith(
          calibration: SensorCalibration(
            dryAdc: dryAdc,
            wetAdc: wetAdc,
            calibratedAt: DateTime.now(),
          ),
        ),
      ),
    );
  }

  Future<void> saveChanges() async {
    final current = state.valueOrNull;
    if (current == null) return;
    state = AsyncData(current.copyWith(isSaving: true));
    final persisted = await ref
        .read(automationRepositoryProvider)
        .saveConfig(current.draft);
    state = AsyncData(
      AutomationState(saved: persisted, draft: persisted, isSaving: false),
    );
  }
}
