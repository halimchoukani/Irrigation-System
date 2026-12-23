import 'package:freezed_annotation/freezed_annotation.dart';

part 'history_data.freezed.dart';
part 'history_data.g.dart';

enum HistoryRange { h24, d7, d30 }

enum HistorySeries { moisture, temperature, humidity }

enum PumpTrigger { auto, manual, schedule }

@freezed
class HistoryPoint with _$HistoryPoint {
  const factory HistoryPoint({
    required DateTime timestamp,
    required double moisturePercent,
    required double temperatureC,
    required double humidityPercent,
  }) = _HistoryPoint;

  factory HistoryPoint.fromJson(Map<String, dynamic> json) =>
      _$HistoryPointFromJson(json);
}

@freezed
class PumpLogEntry with _$PumpLogEntry {
  const factory PumpLogEntry({
    required String id,
    required DateTime startedAt,
    required int durationMinutes,
    required PumpTrigger trigger,
  }) = _PumpLogEntry;

  factory PumpLogEntry.fromJson(Map<String, dynamic> json) =>
      _$PumpLogEntryFromJson(json);
}

@freezed
class DeviceHistoryBundle with _$DeviceHistoryBundle {
  const factory DeviceHistoryBundle({
    required List<HistoryPoint> points,
    required List<PumpLogEntry> pumpLogs,
  }) = _DeviceHistoryBundle;

  factory DeviceHistoryBundle.fromJson(Map<String, dynamic> json) =>
      _$DeviceHistoryBundleFromJson(json);
}
