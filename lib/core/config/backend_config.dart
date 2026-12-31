import 'package:flutter_dotenv/flutter_dotenv.dart';

/// Environment-backed configuration for connecting Flutter to the Python backend
/// (Firebase Realtime Database) and the ESP32 / HiveMQ Cloud MQTT broker.
abstract final class BackendConfig {
  static bool _loaded = false;

  static Future<void> load() async {
    if (_loaded) return;
    try {
      await dotenv.load(fileName: '.env');
    } catch (_) {
      // Allow running tests or `--dart-define` builds without a `.env` asset.
    }
    _loaded = true;
  }

  static String _read(String key, String fallback) {
    if (dotenv.isInitialized) {
      final value = dotenv.env[key]?.trim();
      if (value != null && value.isNotEmpty) {
        return value;
      }
    }
    return fallback;
  }

  static String get deviceId => _read(
        'DEVICE_ID',
        const String.fromEnvironment('DEVICE_ID', defaultValue: 'device01'),
      );

  static String get deviceName => _read(
        'DEVICE_NAME',
        const String.fromEnvironment('DEVICE_NAME', defaultValue: 'Garden 1'),
      );

  static String get mqttBroker => _read(
        'MQTT_BROKER',
        const String.fromEnvironment('MQTT_BROKER', defaultValue: ''),
      );

  static int get mqttPort {
    final raw = _read(
      'MQTT_PORT',
      const String.fromEnvironment('MQTT_PORT', defaultValue: '8883'),
    );
    return int.tryParse(raw) ?? 8883;
  }

  static String get mqttUsername => _read(
        'MQTT_USERNAME',
        const String.fromEnvironment('MQTT_USERNAME', defaultValue: ''),
      );

  static String get mqttPassword => _read(
        'MQTT_PASSWORD',
        const String.fromEnvironment('MQTT_PASSWORD', defaultValue: ''),
      );

  static String get firebaseDatabaseUrl {
    final raw = _read(
      'FIREBASE_DATABASE_URL',
      const String.fromEnvironment('FIREBASE_DATABASE_URL', defaultValue: ''),
    );
    return raw.endsWith('/') ? raw.substring(0, raw.length - 1) : raw;
  }

  static bool get useMockData {
    final raw = _read(
      'USE_MOCK_DATA',
      const String.fromEnvironment('USE_MOCK_DATA', defaultValue: 'false'),
    ).toLowerCase();
    return raw == 'true' || raw == '1' || raw == 'yes';
  }

  static bool get isMqttConfigured =>
      mqttBroker.isNotEmpty &&
      !mqttBroker.contains('YOUR_CLUSTER_ID') &&
      mqttUsername.isNotEmpty &&
      mqttPassword.isNotEmpty;

  static bool get isFirebaseConfigured =>
      firebaseDatabaseUrl.isNotEmpty &&
      !firebaseDatabaseUrl.contains('YOUR_PROJECT_ID');

  static String telemetryTopic(String id) => 'irrigation/$id/telemetry';
  static String commandsTopic(String id) => 'irrigation/$id/commands';
  static String commandResultTopic(String id) => 'irrigation/$id/command_result';
  static String statusTopic(String id) => 'irrigation/$id/status';
  static String settingsTopic(String id) => 'irrigation/$id/settings';
}
