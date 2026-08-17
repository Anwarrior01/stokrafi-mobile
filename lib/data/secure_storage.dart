import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Persists auth tokens and minimal session info outside of widget tree.
class SecureStorage {
  static const _access = 'access_token';
  static const _refresh = 'refresh_token';
  static const _user = 'user_json';

  final FlutterSecureStorage _storage;

  SecureStorage([FlutterSecureStorage? storage])
      : _storage = storage ??
            const FlutterSecureStorage(
              aOptions: AndroidOptions(encryptedSharedPreferences: true),
            );

  Future<void> persistTokens(String access, String refresh) async {
    await _storage.write(key: _access, value: access);
    await _storage.write(key: _refresh, value: refresh);
  }

  Future<void> persistUser(String userJson) async {
    await _storage.write(key: _user, value: userJson);
  }

  Future<String?> get accessToken => _storage.read(key: _access);
  Future<String?> get refreshToken => _storage.read(key: _refresh);
  Future<String?> get userJson => _storage.read(key: _user);

  Future<void> clear() async => _storage.deleteAll();
}
