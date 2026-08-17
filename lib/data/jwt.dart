import 'dart:convert';

/// Decodes the payload of a JWT (no signature verification — the backend
/// enforces authenticity; the client only reads claims for display).
Map<String, dynamic> decodeJwtPayload(String token) {
  final parts = token.split('.');
  if (parts.length != 3) return {};
  final normalized = base64Url.normalize(parts[1]);
  final decoded = utf8.decode(base64Url.decode(normalized));
  final parsed = jsonDecode(decoded);
  return parsed is Map<String, dynamic> ? parsed : {};
}
