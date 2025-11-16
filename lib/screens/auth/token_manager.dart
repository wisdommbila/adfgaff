import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TokenManager {
  // Singleton pattern for TokenManager
  static final TokenManager _instance = TokenManager._internal();

  factory TokenManager() {
    return _instance;
  }

  TokenManager._internal();

  Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('auth_token', token);
  }

  Future<void> saveFCMToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('fcm_token', token);
  }

  Future<void> saveIsloggedIn(bool token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_loggedin', token);
  }

  Future<bool?> getIsloggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('is_loggedin');
  }

  Future<void> saveRefreshToken(String refreshToken) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('refresh_token', refreshToken);
  }

  Future<void> saveUserInfo(String userInfo) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('userInfo', userInfo);
  }

  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('auth_token');
  }

  Future<String?> getFCMToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('fcm_token');
  }

  Future<String?> getRefreshToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('refresh_token');
  }

  Future<String?> getUserInfo() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('userInfo');
  }

  Future<void> deleteToken() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('auth_token');
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future<void> deleteRefreshToken() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('refresh_token');
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future<void> deleteUserInfo() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('userInfo');
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future<void> deleteAllTokens() async {
    await deleteToken();
    await deleteRefreshToken();
    await deleteUserInfo();
  }
}
