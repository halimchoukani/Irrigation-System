import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/backend_config.dart';

/// REST client for Firebase Realtime Database populated by the Python backend.
///
/// Uses the Firebase RTDB REST API so it works across Android, iOS, Windows,
/// macOS, Linux, and Web without requiring native Firebase SDK config files.
class FirebaseRtdbService {
  FirebaseRtdbService({
    http.Client? client,
    String? baseUrl,
  })  : _client = client ?? http.Client(),
        _baseUrl = (baseUrl ?? BackendConfig.firebaseDatabaseUrl)
            .replaceAll(RegExp(r'/+$'), '');

  final http.Client _client;
  final String _baseUrl;

  bool get isConfigured =>
      _baseUrl.isNotEmpty && !_baseUrl.contains('YOUR_PROJECT_ID');

  Uri _buildUri(String path, [Map<String, String>? queryParameters]) {
    final cleanPath = path.replaceAll(RegExp(r'^/+|/+$'), '');
    final base = Uri.parse('$_baseUrl/$cleanPath.json');
    if (queryParameters == null || queryParameters.isEmpty) {
      return base;
    }
    return base.replace(queryParameters: queryParameters);
  }

  Future<dynamic> getPath(
    String path, {
    Map<String, String>? queryParameters,
  }) async {
    if (!isConfigured) return null;
    final uri = _buildUri(path, queryParameters);
    final response = await _client
        .get(uri)
        .timeout(const Duration(seconds: 8));

    if (response.statusCode == 404) {
      return null;
    }
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw FirebaseRtdbException(
        statusCode: response.statusCode,
        message: response.body,
      );
    }
    if (response.body.isEmpty || response.body == 'null') {
      return null;
    }
    return jsonDecode(response.body);
  }

  Future<void> putPath(String path, Map<String, dynamic> data) async {
    if (!isConfigured) return;
    final uri = _buildUri(path);
    final response = await _client
        .put(
          uri,
          headers: const {'Content-Type': 'application/json'},
          body: jsonEncode(data),
        )
        .timeout(const Duration(seconds: 8));

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw FirebaseRtdbException(
        statusCode: response.statusCode,
        message: response.body,
      );
    }
  }

  Future<Map<String, dynamic>?> getLatest(String deviceId) async {
    final data = await getPath('devices/$deviceId/latest');
    return data is Map<String, dynamic> ? data : null;
  }

  Future<Map<String, dynamic>?> getStatus(String deviceId) async {
    final data = await getPath('devices/$deviceId/status');
    return data is Map<String, dynamic> ? data : null;
  }

  Future<Map<String, dynamic>?> getSettings(String deviceId) async {
    final data = await getPath('devices/$deviceId/settings');
    return data is Map<String, dynamic> ? data : null;
  }

  Future<void> saveSettings(
    String deviceId,
    Map<String, dynamic> settings,
  ) {
    return putPath('devices/$deviceId/settings', settings);
  }

  Future<Map<String, dynamic>?> getLastCommandResult(String deviceId) async {
    final data = await getPath('devices/$deviceId/last_command_result');
    return data is Map<String, dynamic> ? data : null;
  }

  Future<Map<String, dynamic>> getHistory(
    String deviceId, {
    int limitToLast = 120,
  }) async {
    return _getOrderedMap(
      'devices/$deviceId/history',
      limitToLast: limitToLast,
    );
  }

  Future<Map<String, dynamic>> getEvents(
    String deviceId, {
    int limitToLast = 100,
  }) async {
    return _getOrderedMap(
      'devices/$deviceId/events',
      limitToLast: limitToLast,
    );
  }

  Future<Map<String, dynamic>> _getOrderedMap(
    String path, {
    required int limitToLast,
  }) async {
    try {
      final indexed = await getPath(
        path,
        queryParameters: {
          'orderBy': '"timestamp"',
          'limitToLast': '$limitToLast',
        },
      );
      if (indexed is Map<String, dynamic>) {
        return indexed;
      }
      return const {};
    } on FirebaseRtdbException catch (e) {
      // Fallback when `.indexOn: ["timestamp"]` is not yet configured in rules.
      if (e.statusCode == 400) {
        final raw = await getPath(path);
        if (raw is Map<String, dynamic>) {
          return raw;
        }
      }
      rethrow;
    }
  }

  void dispose() {
    _client.close();
  }
}

class FirebaseRtdbException implements Exception {
  const FirebaseRtdbException({
    required this.statusCode,
    required this.message,
  });

  final int statusCode;
  final String message;

  @override
  String toString() => 'FirebaseRtdbException($statusCode): $message';
}
