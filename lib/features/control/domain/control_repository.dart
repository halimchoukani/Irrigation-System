import '../../dashboard/domain/sensor_reading.dart';
import 'pump_command.dart';

abstract interface class ControlRepository {
  Future<PumpState> fetchPumpState(String deviceId);
  Future<PumpState> setPumpPower({
    required String deviceId,
    required bool turnOn,
    required int durationMinutes,
  });
  Future<PumpState> setMode({
    required String deviceId,
    required IrrigationMode mode,
  });
}
