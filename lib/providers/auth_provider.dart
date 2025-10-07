import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class AuthProvider with ChangeNotifier {
  final AuthService _authService = AuthService();
  String? _token;
  bool _isLoading = false;

  String? get token => _token;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _token != null;

  Future<bool> login(String username, String password) async {
    _isLoading = true;
    notifyListeners();

    final token = await _authService.login(username, password);
    _token = token;

    _isLoading = false;
    notifyListeners();
    return token != null;
  }

  Future<bool> register(String username, String password, String email) async {
    _isLoading = true;
    notifyListeners();

    final success = await _authService.register(username, password, email);

    _isLoading = false;
    notifyListeners();
    return success;
  }

  Future<void> autoLogin() async {
    _token = await _authService.getToken();
    notifyListeners();
  }

  Future<void> logout(BuildContext context) async {
    await _authService.logout(context);
    _token = null;
    notifyListeners();
  }
}
