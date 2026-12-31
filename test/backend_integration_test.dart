import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:verdant_esp/core/config/backend_config.dart';
import 'package:verdant_esp/core/services/firebase_rtdb_service.dart';
import 'package:verdant_esp/core/services/mqtt_service.dart';
import 'package:verdant_esp/features/history/data/live_history_repository.dart';
import 'package:verdant_esp/features/history/domain/history_data.dart';
import 'package:verdant_esp/features/notifications/data/live_notification_repository.dart';
import 'package:verdant_esp/features/notifications/domain/alert_item.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  SharedPreferences.setMockInitialValues({});

  group('BackendConfig topics', () {
    test('build MQTT topics matching docs/MQTT_PROTOCOL.md', () {
      expect(
        BackendConfig.telemetryTopic('device01'),
        'irrigation/device01/telemetry',
      );
      expect(
        BackendConfig.commandsTopic('device01'),
        'irrigation/device01/commands',
      );
      expect(
        BackendConfig.commandResultTopic('device01'),
        'irrigation/device01/command_result',
      );
      expect(
        BackendConfig.statusTopic('device01'),
        'irrigation/device01/status',
      );
      expect(
        BackendConfig.settingsTopic('device01'),
        'irrigation/device01/settings',
      );
    });
  });

  group('MQTT payload parsing', () {
    test('parses telemetry payload from ESP32/backend schema', () {
      final msg = MqttTelemetryMessage.fromJson({
        'device_id': 'device01',
        'soil_moisture': 25.5,
        'soil_raw': 2900,
        'water_available': true,
        'pump_running': false,
        'fan_running': false,
        'irrigation_mode': 'AUTO',
        'irrigation_status': 'IDLE',
        'timestamp': 1700000000,
      });

      expect(msg.deviceId, 'device01');
      expect(msg.soilMoisture, 25.5);
      expect(msg.soilRaw, 2900);
      expect(msg.waterAvailable, isTrue);
      expect(msg.pumpRunning, isFalse);
      expect(msg.irrigationMode, 'AUTO');
      expect(msg.timestamp, DateTime.fromMillisecondsSinceEpoch(1700000000000));
    });

    test('parses command_result payload', () {
      final res = MqttCommandResultMessage.fromJson({
        'device_id': 'device01',
        'command_id': 'cmd-001',
        'success': true,
        'message': 'Manual pump started',
        'pump_running': true,
        'fan_running': false,
        'irrigation_mode': 'MANUAL',
        'irrigation_status': 'WATERING',
        'timestamp': 1700000010,
      });

      expect(res.commandId, 'cmd-001');
      expect(res.success, isTrue);
      expect(res.pumpRunning, isTrue);
      expect(res.irrigationMode, 'MANUAL');
    });
  });

  group('FirebaseRtdbService & Live repositories', () {
    test('reads history and pairs PUMP_STARTED/PUMP_STOPPED events', () async {
      final nowSec = DateTime.now().millisecondsSinceEpoch ~/ 1000;
      final client = MockClient((request) async {
        if (request.url.path.endsWith('/history.json')) {
          return http.Response(
            jsonEncode({
              'h1': {
                'soil_moisture': 32.0,
                'water_available': true,
                'pump_running': false,
                'timestamp': nowSec - 600,
              },
              'h2': {
                'soil_moisture': 48.0,
                'water_available': true,
                'pump_running': true,
                'timestamp': nowSec - 300,
              },
            }),
            200,
          );
        }
        if (request.url.path.endsWith('/events.json')) {
          return http.Response(
            jsonEncode({
              'e1': {'event': 'PUMP_STARTED', 'timestamp': nowSec - 600},
              'e2': {'event': 'PUMP_STOPPED', 'timestamp': nowSec - 300},
            }),
            200,
          );
        }
        return http.Response('null', 200);
      });

      final rtdb = FirebaseRtdbService(
        client: client,
        baseUrl: 'https://example-default-rtdb.firebaseio.com',
      );
      final repo = LiveHistoryRepository(rtdb: rtdb);
      final bundle = await repo.fetchHistory(
        deviceId: 'device01',
        range: HistoryRange.h24,
      );

      expect(bundle.points.length, 2);
      expect(bundle.points.first.moisturePercent, 32.0);
      expect(bundle.points.last.moisturePercent, 48.0);
      expect(bundle.pumpLogs.length, 1);
      expect(bundle.pumpLogs.first.durationMinutes, 5);
    });

    test('maps WATER_TANK_EMPTY and SENSOR_ERROR events to AlertItem', () async {
      final nowSec = DateTime.now().millisecondsSinceEpoch ~/ 1000;
      final client = MockClient((request) async {
        if (request.url.path.endsWith('/events.json')) {
          return http.Response(
            jsonEncode({
              'e1': {'event': 'WATER_TANK_EMPTY', 'timestamp': nowSec - 120},
              'e2': {'event': 'SENSOR_ERROR', 'timestamp': nowSec - 60},
            }),
            200,
          );
        }
        if (request.url.path.endsWith('/status.json')) {
          return http.Response(
            jsonEncode({'online': false, 'timestamp': nowSec - 30}),
            200,
          );
        }
        return http.Response('null', 200);
      });

      final rtdb = FirebaseRtdbService(
        client: client,
        baseUrl: 'https://example-default-rtdb.firebaseio.com',
      );
      final repo = LiveNotificationRepository(rtdb: rtdb);
      final alerts = await repo.fetchAlerts();

      expect(alerts.length, 3);
      expect(alerts.any((a) => a.kind == AlertKind.lowTank), isTrue);
      expect(alerts.any((a) => a.kind == AlertKind.sensorFailure), isTrue);
      expect(alerts.any((a) => a.kind == AlertKind.deviceOffline), isTrue);
    });
  });
}
