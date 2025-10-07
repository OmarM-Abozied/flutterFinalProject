import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../screens/login_screen.dart';

class AuthService {
  final Dio _dio = Dio(BaseOptions(baseUrl: 'https://dummyjson.com'));

  Future<String?> login(String username, String password) async {
    try {
      final res = await _dio.post('/auth/login', data: {
        'username': username,
        'password': password,
      });

      if (res.statusCode == 200) {
        final token = res.data['accessToken'];
        if (token != null) {
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('user_token', token);
          return token;
        }
      }
      return null;
    } catch (e) {
      debugPrint('Login error: $e');
      return null;
    }
  }

  Future<bool> register(String username, String password, String email) async {
    try {
      final res = await _dio.post('/users/add', data: {
        'username': username,
        'password': password,
        'email': email,
      });

      if (res.statusCode == 200 || res.statusCode == 201) {
        debugPrint('Register success');
        return true;
      } else {
        debugPrint('Register failed');
        return false;
      }
    } catch (e) {
      debugPrint('Register error: $e');
      return false;
    }
  }

  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('user_token');
  }

  Future<void> logout(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('user_token');

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );
  }
}
