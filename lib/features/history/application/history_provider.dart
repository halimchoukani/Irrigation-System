import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/mock_history_repository.dart';
import '../domain/history_data.dart';
import '../domain/history_repository.dart';

final historyRepositoryProvider = Provider<HistoryRepository>(
  (ref) => MockHistoryRepository(),
);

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
