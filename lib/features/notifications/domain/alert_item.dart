import 'package:freezed_annotation/freezed_annotation.dart';

part 'alert_item.freezed.dart';
part 'alert_item.g.dart';

enum AlertKind { drySoil, lowTank, deviceOffline, sensorFailure }

@freezed
class AlertItem with _$AlertItem {
  const factory AlertItem({
    required String id,
    required String deviceName,
    required AlertKind kind,
    required DateTime timestamp,
    required bool isRead,
  }) = _AlertItem;

  factory AlertItem.fromJson(Map<String, dynamic> json) =>
      _$AlertItemFromJson(json);
}

@freezed
class NotificationPreferences with _$NotificationPreferences {
  const factory NotificationPreferences({
    @Default(true) bool drySoilEnabled,
    @Default(true) bool lowTankEnabled,
    @Default(true) bool deviceOfflineEnabled,
    @Default(true) bool sensorFailureEnabled,
    @Default(15) int offlineTimeoutMinutes,
  }) = _NotificationPreferences;

  factory NotificationPreferences.fromJson(Map<String, dynamic> json) =>
      _$NotificationPreferencesFromJson(json);
}
