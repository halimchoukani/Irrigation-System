import 'dart:async';

import '../../../core/services/firebase_rtdb_service.dart';
import '../../../core/services/mqtt_service.dart';
import '../domain/sensor_reading.dart';
import '../domain/sensor_repository.dart';

class LiveSensorRepository implements SensorRepository {
  LiveSensorRepository({
    required FirebaseRtdbService rtdb,
    required IrrigationMqttService mqtt,
  })  : _rtdb = rtdb,
        _mqtt = mqtt;

  final FirebaseRtdbService _rtdb;
  final IrrigationMqttService _mqtt;

  SensorReading _fromMqtt(MqttTelemetryMessage msg) {
    return SensorReading(
      deviceId: msg.deviceId,
      moisturePercent: msg.soilMoisture ?? 0.0,
      temperatureC: 0.0,
      humidityPercent: 0.0,
      tankLevelPercent: msg.waterAvailable ? 100.0 : 0.0,
      pumpOn: msg.pumpRunning,
      mode: msg.irrigationMode == 'MANUAL'
          ? IrrigationMode.manual
          : IrrigationMode.auto,
      timestamp: msg.timestamp,
    );
  }

  SensorReading _fromFirebaseMap(String deviceId, Map<String, dynamic> map) {
    final rawTs = map['timestamp'];
    final tsSeconds = rawTs is int && rawTs > 0
        ? rawTs
        : DateTime.now().millisecondsSinceEpoch ~/ 1000;
    final modeStr =
        (map['irrigation_mode'] as String?)?.toUpperCase() ?? 'AUTO';
    return SensorReading(
      deviceId: deviceId,
      moisturePercent: (map['soil_moisture'] as num?)?.toDouble() ?? 0.0,
      temperatureC: (map['temperature_c'] as num?)?.toDouble() ?? 0.0,
      humidityPercent: (map['humidity_percent'] as num?)?.toDouble() ?? 0.0,
      tankLevelPercent: (map['water_available'] == true) ? 100.0 : 0.0,
      pumpOn: map['pump_running'] == true,
      mode: modeStr == 'MANUAL' ? IrrigationMode.manual : IrrigationMode.auto,
      timestamp: DateTime.fromMillisecondsSinceEpoch(tsSeconds * 1000),
    );
  }

  SensorReading _emptyReading(String deviceId) {
    return SensorReading(
      deviceId: deviceId,
      moisturePercent: 0.0,
      temperatureC: 0.0,
      humidityPercent: 0.0,
      tankLevelPercent: 0.0,
      pumpOn: false,
      mode: IrrigationMode.auto,
      timestamp: DateTime.now(),
    );
  }

  @override
  Future<SensorReading> fetchLatestReading(String deviceId) async {
    final cached = _mqtt.latestTelemetryFor(deviceId);
    if (cached != null) {
      return _fromMqtt(cached);
    }

    try {
      final latest = await _rtdb.getLatest(deviceId);
      if (latest != null) {
        return _fromFirebaseMap(deviceId, latest);
      }
    } catch (_) {
      // Fall through to empty reading when offline/uninitialized.
    }
    return _emptyReading(deviceId);
  }

  @override
  Stream<SensorReading> watchDeviceReadings(String deviceId) {
    final controller = StreamController<SensorReading>();
    StreamSubscription<MqttTelemetryMessage>? telemetrySub;
    StreamSubscription<MqttCommandResultMessage>? commandSub;
    Timer? pollTimer;
    SensorReading? lastEmitted;

    void emit(SensorReading reading) {
      if (controller.isClosed) return;
      lastEmitted = reading;
      controller.add(reading);
    }

    Future<void> init() async {
      // 1. Emit initial snapshot from MQTT cache or Firebase RTDB.
      final initial = await fetchLatestReading(deviceId);
      emit(initial);

      // 2. Connect to HiveMQ Cloud MQTT in the background.
      unawaited(
        _mqtt.ensureConnected(deviceId: deviceId).catchError((_) {}),
      );

      // 3. Listen for real-time MQTT telemetry.
      telemetrySub = _mqtt.telemetryStream
          .where((msg) => msg.deviceId == deviceId)
          .listen((msg) => emit(_fromMqtt(msg)));

      // 4. Reconcile pump/mode immediately when command_result arrives.
      commandSub = _mqtt.commandResultStream
          .where((res) => res.deviceId == deviceId)
          .listen((res) {
        final base = lastEmitted ?? _emptyReading(deviceId);
        emit(
          base.copyWith(
            pumpOn: res.pumpRunning,
            mode: res.irrigationMode == 'MANUAL'
                ? IrrigationMode.manual
                : IrrigationMode.auto,
            timestamp: res.timestamp,
          ),
        );
      });

      // 5. Fallback periodic Firebase RTDB poll when MQTT is disconnected.
      pollTimer = Timer.periodic(const Duration(seconds: 15), (_) async {
        if (_mqtt.isConnected) return;
        try {
          final latest = await _rtdb.getLatest(deviceId);
          if (latest != null) {
            emit(_fromFirebaseMap(deviceId, latest));
          }
        } catch (_) {}
      });
    }

    controller.onListen = init;
    controller.onCancel = () async {
      await telemetrySub?.cancel();
      await commandSub?.cancel();
      pollTimer?.cancel();
      await controller.close();
    };

    return controller.stream;
  }
}
