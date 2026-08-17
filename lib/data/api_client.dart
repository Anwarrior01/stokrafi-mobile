import 'dart:convert';
import 'package:http/http.dart' as http;
import 'secure_storage.dart';

/// Base URL of the NestJS backend.
///
/// - Physical device on same network: use your dev machine's LAN IP
///   (e.g. http://192.168.1.20:3001).
/// - Android emulator: use http://10.0.2.2:3001.
/// - Flutter Web / desktop on the same machine: http://localhost:3001.
const String kApiBaseUrl = 'http://localhost:3001';

class ApiException implements Exception {
  final int status;
  final String message;
  ApiException(this.status, this.message);
  @override
  String toString() => 'ApiException($status): $message';
}

/// Thin REST client that attaches the bearer token and decodes JSON.
class ApiClient {
  final SecureStorage secure;
  final http.Client _http;

  ApiClient({required this.secure, http.Client? client})
      : _http = client ?? http.Client();

  Future<Map<String, String>> _headers() async {
    final token = await secure.accessToken;
    return {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  Uri _uri(String path) => Uri.parse('$kApiBaseUrl$path');

  dynamic _decode(http.Response res) {
    final body = res.body.isNotEmpty ? jsonDecode(res.body) : null;
    if (res.statusCode >= 200 && res.statusCode < 300) return body;
    final msg = body is Map ? body['message']?.toString() ?? 'Request failed'
        : 'Request failed';
    throw ApiException(res.statusCode, msg);
  }

  Future<dynamic> get(String path) async =>
      _decode(await _http.get(_uri(path), headers: await _headers()));

  Future<dynamic> post(String path, Map<String, dynamic> body) async =>
      _decode(await _http.post(_uri(path),
          headers: await _headers(), body: jsonEncode(body)));

  Future<dynamic> put(String path, Map<String, dynamic> body) async =>
      _decode(await _http.put(_uri(path),
          headers: await _headers(), body: jsonEncode(body)));

  Future<dynamic> delete(String path) async =>
      _decode(await _http.delete(_uri(path), headers: await _headers()));
}
