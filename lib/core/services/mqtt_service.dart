import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:mqtt_client/mqtt_client.dart';
import 'package:mqtt_client/mqtt_server_client.dart';
import 'package:uuid/uuid.dart';

import '../config/backend_config.dart';

class MqttTelemetryMessage {
  const MqttTelemetryMessage({
    required this.deviceId,
    required this.soilMoisture,
    required this.soilRaw,
    required this.waterAvailable,
    required this.pumpRunning,
    required this.fanRunning,
    required this.irrigationMode,
    required this.irrigationStatus,
    required this.timestamp,
  });

  final String deviceId;
  final double? soilMoisture;
  final int? soilRaw;
  final bool waterAvailable;
  final bool pumpRunning;
  final bool fanRunning;
  final String irrigationMode;
  final String irrigationStatus;
  final DateTime timestamp;

  factory MqttTelemetryMessage.fromJson(Map<String, dynamic> json) {
    final rawTs = json['timestamp'];
    final tsSeconds = rawTs is int && rawTs > 0
        ? rawTs
        : DateTime.now().millisecondsSinceEpoch ~/ 1000;
    return MqttTelemetryMessage(
      deviceId: (json['device_id'] as String?)?.trim() ?? BackendConfig.deviceId,
      soilMoisture: (json['soil_moisture'] as num?)?.toDouble(),
      soilRaw: (json['soil_raw'] as num?)?.toInt(),
      waterAvailable: json['water_available'] == true,
      pumpRunning: json['pump_running'] == true,
      fanRunning: json['fan_running'] == true,
      irrigationMode:
          (json['irrigation_mode'] as String?)?.toUpperCase() ?? 'AUTO',
      irrigationStatus:
          (json['irrigation_status'] as String?)?.toUpperCase() ?? 'IDLE',
      timestamp: DateTime.fromMillisecondsSinceEpoch(tsSeconds * 1000),
    );
  }
}

class MqttStatusMessage {
  const MqttStatusMessage({
    required this.deviceId,
    required this.online,
    required this.timestamp,
  });

  final String deviceId;
  final bool online;
  final DateTime timestamp;

  factory MqttStatusMessage.fromJson(Map<String, dynamic> json) {
    final rawTs = json['timestamp'];
    final tsSeconds = rawTs is int && rawTs > 0
        ? rawTs
        : DateTime.now().millisecondsSinceEpoch ~/ 1000;
    return MqttStatusMessage(
      deviceId: (json['device_id'] as String?)?.trim() ?? BackendConfig.deviceId,
      online: json['online'] == true,
      timestamp: DateTime.fromMillisecondsSinceEpoch(tsSeconds * 1000),
    );
  }
}

class MqttCommandResultMessage {
  const MqttCommandResultMessage({
    required this.deviceId,
    required this.commandId,
    required this.success,
    required this.message,
    required this.pumpRunning,
    required this.fanRunning,
    required this.irrigationMode,
    required this.irrigationStatus,
    required this.timestamp,
  });

  final String deviceId;
  final String commandId;
  final bool success;
  final String message;
  final bool pumpRunning;
  final bool fanRunning;
  final String irrigationMode;
  final String irrigationStatus;
  final DateTime timestamp;

  factory MqttCommandResultMessage.fromJson(Map<String, dynamic> json) {
    final rawTs = json['timestamp'];
    final tsSeconds = rawTs is int && rawTs > 0
        ? rawTs
        : DateTime.now().millisecondsSinceEpoch ~/ 1000;
    return MqttCommandResultMessage(
      deviceId: (json['device_id'] as String?)?.trim() ?? BackendConfig.deviceId,
      commandId: (json['command_id'] as String?) ?? '',
      success: json['success'] == true,
      message: (json['message'] as String?) ?? '',
      pumpRunning: json['pump_running'] == true,
      fanRunning: json['fan_running'] == true,
      irrigationMode:
          (json['irrigation_mode'] as String?)?.toUpperCase() ?? 'AUTO',
      irrigationStatus:
          (json['irrigation_status'] as String?)?.toUpperCase() ?? 'IDLE',
      timestamp: DateTime.fromMillisecondsSinceEpoch(tsSeconds * 1000),
    );
  }
}

/// HiveMQ Cloud MQTT-over-TLS client implementing `docs/MQTT_PROTOCOL.md`.
class IrrigationMqttService {
  IrrigationMqttService({Uuid? uuid}) : _uuid = uuid ?? const Uuid();

  final Uuid _uuid;
  MqttServerClient? _client;
  StreamSubscription<List<MqttReceivedMessage<MqttMessage>>>? _updatesSub;
  Future<void>? _connectingFuture;
  final Set<String> _subscribedDevices = <String>{};

  final _telemetryController =
      StreamController<MqttTelemetryMessage>.broadcast();
  final _statusController = StreamController<MqttStatusMessage>.broadcast();
  final _commandResultController =
      StreamController<MqttCommandResultMessage>.broadcast();
  final _connectionController = StreamController<bool>.broadcast();

  final Map<String, MqttTelemetryMessage> _latestTelemetry = {};
  final Map<String, MqttStatusMessage> _latestStatus = {};

  Stream<MqttTelemetryMessage> get telemetryStream => _telemetryController.stream;
  Stream<MqttStatusMessage> get statusStream => _statusController.stream;
  Stream<MqttCommandResultMessage> get commandResultStream =>
      _commandResultController.stream;
  Stream<bool> get connectionStream => _connectionController.stream;

  MqttTelemetryMessage? latestTelemetryFor(String deviceId) =>
      _latestTelemetry[deviceId];
  MqttStatusMessage? latestStatusFor(String deviceId) =>
      _latestStatus[deviceId];

  bool get isConnected =>
      _client?.connectionStatus?.state == MqttConnectionState.connected;

  Future<void> ensureConnected({String? deviceId}) async {
    if (kIsWeb || !BackendConfig.isMqttConfigured) {
      return;
    }

    if (isConnected) {
      if (deviceId != null) {
        _subscribeDevice(deviceId);
      }
      return;
    }

    if (_connectingFuture != null) {
      await _connectingFuture;
      if (deviceId != null && isConnected) {
        _subscribeDevice(deviceId);
      }
      return;
    }

    _connectingFuture = _connectInternal();
    try {
      await _connectingFuture;
      if (deviceId != null && isConnected) {
        _subscribeDevice(deviceId);
      }
    } finally {
      _connectingFuture = null;
    }
  }

  Future<void> _connectInternal() async {
    final clientId = 'flutter-${_uuid.v4().substring(0, 8)}';
    final client = MqttServerClient.withPort(
      BackendConfig.mqttBroker,
      clientId,
      BackendConfig.mqttPort,
    );

    client.secure = true;
    client.securityContext = SecurityContext.defaultContext;
    client.keepAlivePeriod = 60;
    client.connectTimeoutPeriod = 8000;
    client.autoReconnect = true;
    client.resubscribeOnAutoReconnect = true;
    client.logging(on: false);

    client.onConnected = () {
      _connectionController.add(true);
      for (final id in _subscribedDevices) {
        _subscribeTopicsFor(client, id);
      }
    };
    client.onDisconnected = () {
      _connectionController.add(false);
    };
    client.onAutoReconnected = () {
      _connectionController.add(true);
    };

    client.connectionMessage = MqttConnectMessage()
        .withClientIdentifier(clientId)
        .authenticateAs(
          BackendConfig.mqttUsername,
          BackendConfig.mqttPassword,
        )
        .startClean()
        .withWillQos(MqttQos.atLeastOnce);

    try {
      await client.connect(
        BackendConfig.mqttUsername,
        BackendConfig.mqttPassword,
      );
    } catch (_) {
      client.disconnect();
      rethrow;
    }

    if (client.connectionStatus?.state != MqttConnectionState.connected) {
      final status = client.connectionStatus;
      client.disconnect();
      throw Exception('MQTT connection failed: $status');
    }

    _client = client;
    _connectionController.add(true);
    await _updatesSub?.cancel();
    _updatesSub = client.updates?.listen(_handleIncomingMessages);
  }

  void _subscribeDevice(String deviceId) {
    _subscribedDevices.add(deviceId);
    final client = _client;
    if (client != null &&
        client.connectionStatus?.state == MqttConnectionState.connected) {
      _subscribeTopicsFor(client, deviceId);
    }
  }

  void _subscribeTopicsFor(MqttServerClient client, String deviceId) {
    client.subscribe(
      BackendConfig.telemetryTopic(deviceId),
      MqttQos.atMostOnce,
    );
    client.subscribe(
      BackendConfig.statusTopic(deviceId),
      MqttQos.atLeastOnce,
    );
    client.subscribe(
      BackendConfig.commandResultTopic(deviceId),
      MqttQos.atLeastOnce,
    );
  }

  void _handleIncomingMessages(
    List<MqttReceivedMessage<MqttMessage>> messages,
  ) {
    for (final msg in messages) {
      final payload = msg.payload;
      if (payload is! MqttPublishMessage) continue;
      final text = MqttPublishPayload.bytesToStringAsString(
        payload.payload.message,
      );

      Map<String, dynamic> decoded;
      try {
        final parsed = jsonDecode(text);
        if (parsed is! Map<String, dynamic>) continue;
        decoded = parsed;
      } catch (_) {
        continue;
      }

      final topic = msg.topic;
      if (topic.endsWith('/telemetry')) {
        final telemetry = MqttTelemetryMessage.fromJson(decoded);
        _latestTelemetry[telemetry.deviceId] = telemetry;
        _telemetryController.add(telemetry);
      } else if (topic.endsWith('/status')) {
        final status = MqttStatusMessage.fromJson(decoded);
        _latestStatus[status.deviceId] = status;
        _statusController.add(status);
      } else if (topic.endsWith('/command_result')) {
        final result = MqttCommandResultMessage.fromJson(decoded);
        _commandResultController.add(result);
      }
    }
  }

  /// Publish a command to `irrigation/{deviceId}/commands` and await its
  /// `command_result` confirmation from the ESP32.
  Future<MqttCommandResultMessage?> sendCommand({
    required String deviceId,
    required String action,
    Duration timeout = const Duration(seconds: 6),
  }) async {
    await ensureConnected(deviceId: deviceId);
    final client = _client;
    if (client == null || !isConnected) {
      throw StateError('MQTT client is not connected');
    }

    final commandId = 'cmd-${_uuid.v4().substring(0, 8)}';
    final builder = MqttClientPayloadBuilder()
      ..addUTF8String(
        jsonEncode({
          'command_id': commandId,
          'action': action,
        }),
      );

    final completer = Completer<MqttCommandResultMessage?>();
    late final StreamSubscription<MqttCommandResultMessage> sub;
    sub = commandResultStream.listen((result) {
      if (result.commandId == commandId && !completer.isCompleted) {
        completer.complete(result);
        sub.cancel();
      }
    });

    client.publishMessage(
      BackendConfig.commandsTopic(deviceId),
      MqttQos.atLeastOnce,
      builder.payload!,
    );

    try {
      return await completer.future.timeout(timeout, onTimeout: () {
        sub.cancel();
        return null;
      });
    } finally {
      await sub.cancel();
    }
  }

  /// Publish validated settings to `irrigation/{deviceId}/settings` (retained).
  Future<void> publishSettings({
    required String deviceId,
    required int moistureThreshold,
    required int moistureStop,
    required int maxPumpDuration,
  }) async {
    await ensureConnected(deviceId: deviceId);
    final client = _client;
    if (client == null || !isConnected) {
      return;
    }

    final builder = MqttClientPayloadBuilder()
      ..addUTF8String(
        jsonEncode({
          'moisture_threshold': moistureThreshold,
          'moisture_stop': moistureStop,
          'max_pump_duration': maxPumpDuration,
        }),
      );

    client.publishMessage(
      BackendConfig.settingsTopic(deviceId),
      MqttQos.atLeastOnce,
      builder.payload!,
      retain: true,
    );
  }

  Future<void> dispose() async {
    await _updatesSub?.cancel();
    _client?.disconnect();
    await _telemetryController.close();
    await _statusController.close();
    await _commandResultController.close();
    await _connectionController.close();
  }
}
