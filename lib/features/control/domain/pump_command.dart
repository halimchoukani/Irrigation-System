import 'package:freezed_annotation/freezed_annotation.dart';
import '../../dashboard/domain/sensor_reading.dart';

part 'pump_command.freezed.dart';
part 'pump_command.g.dart';

@freezed
class PumpState with _$PumpState {
  const factory PumpState({
    required String deviceId,
    required bool isOn,
    required bool isPending,
    required IrrigationMode mode,
    required int manualDurationMinutes,
    required int maxRuntimeMinutes,
    DateTime? startedAt,
  }) = _PumpState;

  factory PumpState.fromJson(Map<String, dynamic> json) =>
      _$PumpStateFromJson(json);
}
