import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/config/backend_config.dart';
import '../../../core/services/backend_providers.dart';
import '../data/live_history_repository.dart';
import '../data/mock_history_repository.dart';
import '../domain/history_data.dart';
import '../domain/history_repository.dart';

final historyRepositoryProvider = Provider<HistoryRepository>((ref) {
  if (BackendConfig.useMockData) {
    return MockHistoryRepository();
  }
  return LiveHistoryRepository(
    rtdb: ref.watch(firebaseRtdbServiceProvider),
  );
});

final historyRangeProvider =
    StateProvider<HistoryRange>((ref) => HistoryRange.d7);

final historySeriesProvider =
    StateProvider<HistorySeries>((ref) => HistorySeries.moisture);

final historyBundleProvider = FutureProvider.family<DeviceHistoryBundle,
    ({String deviceId, HistoryRange range})>((ref, params) {
  return ref
      .watch(historyRepositoryProvider)
      .fetchHistory(deviceId: params.deviceId, range: params.range);
});
