import 'history_data.dart';

abstract interface class HistoryRepository {
  Future<DeviceHistoryBundle> fetchHistory({
    required String deviceId,
    required HistoryRange range,
  });
}
