import 'dart:convert';
import 'api_client.dart';
import 'secure_storage.dart';
import 'jwt.dart';
import '../domain/models.dart';

/// Handles authentication against the NestJS API and token persistence.
/// Note: auth endpoints return only a token pair; the user is reconstructed
/// from the JWT payload.
class AuthRepository {
  final ApiClient api;
  final SecureStorage secure;

  AuthRepository({required this.api, required this.secure});

  Future<User> _sessionFromTokens(Map<String, dynamic> json) async {
    final access = json['accessToken']?.toString() ?? '';
    final refresh = json['refreshToken']?.toString() ?? '';
    final user = User.fromJwt(decodeJwtPayload(access));
    await secure.persistTokens(access, refresh);
    await secure.persistUser(jsonEncode(user.toJson()));
    return user;
  }

  /// First manager (business owner) signup with template selection.
  Future<User> registerManager({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    required String businessName,
    required String templateKey,
  }) async {
    final res = await api.post('/auth/register/manager', {
      'businessName': businessName,
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
      'password': password,
      'templateKey': templateKey,
      'locale': 'en',
    });
    return _sessionFromTokens(res as Map<String, dynamic>);
  }

  Future<User> login(String email, String password) async {
    final res = await api.post('/auth/login', {
      'email': email,
      'password': password,
    });
    return _sessionFromTokens(res as Map<String, dynamic>);
  }

  Future<User?> currentUser() async {
    final raw = await secure.userJson;
    if (raw == null) return null;
    try {
      return User.fromJson(jsonDecode(raw));
    } catch (_) {
      return null;
    }
  }

  Future<void> logout() async => secure.clear();
}
