import 'package:flutter/material.dart';
import 'data/api_client.dart';
import 'data/auth_repository.dart';
import 'data/secure_storage.dart';
import 'domain/models.dart';

class AppState extends ChangeNotifier {
  AppState() {
    _secure = SecureStorage();
    _api = ApiClient(secure: _secure);
    _auth = AuthRepository(api: _api, secure: _secure);
  }

  late final SecureStorage _secure;
  late final ApiClient _api;
  late final AuthRepository _auth;

  AuthRepository get auth => _auth;
  ApiClient get api => _api;

  AppStatus status = AppStatus.loading;
  User? user;
  String? errorMessage;

  ThemeMode themeMode = ThemeMode.system;
  Locale locale = const Locale('en');

  Future<void> load() async {
    user = await _auth.currentUser();
    status = user != null ? AppStatus.authed : AppStatus.anon;
    notifyListeners();
  }

  Future<void> login(String email, String password) async {
    errorMessage = null;
    try {
      user = await _auth.login(email, password);
      status = AppStatus.authed;
      notifyListeners();
    } on ApiException catch (e) {
      errorMessage = e.message;
      notifyListeners();
      rethrow;
    }
  }

  Future<void> registerManager({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    required String businessName,
    required String templateKey,
  }) async {
    errorMessage = null;
    try {
      user = await _auth.registerManager(
        firstName: firstName,
        lastName: lastName,
        email: email,
        password: password,
        businessName: businessName,
        templateKey: templateKey,
      );
      status = AppStatus.authed;
      notifyListeners();
    } on ApiException catch (e) {
      errorMessage = e.message;
      notifyListeners();
      rethrow;
    }
  }

  Future<void> logout() async {
    await _auth.logout();
    user = null;
    status = AppStatus.anon;
    notifyListeners();
  }

  void setTheme(ThemeMode mode) {
    themeMode = mode;
    notifyListeners();
  }

  void setLocale(Locale next) {
    locale = next;
    notifyListeners();
  }
}

enum AppStatus { loading, authed, anon }
