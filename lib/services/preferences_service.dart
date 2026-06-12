// lib/services/preferences_service.dart

import 'package:shared_preferences/shared_preferences.dart';

class PreferencesService {
  static const String _keyLastUsername = 'last_username';
  static const String _keyTotalReports = 'total_reports';
  static const String _keyDarkMode = 'dark_mode';

  static Future<void> saveUsername(String username) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyLastUsername, username);
  }

  static Future<String?> getUsername() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyLastUsername);
  }

  static Future<void> incrementTotalReports() async {
    final prefs = await SharedPreferences.getInstance();
    final current = prefs.getInt(_keyTotalReports) ?? 0;
    await prefs.setInt(_keyTotalReports, current + 1);
  }

  static Future<int> getTotalReports() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_keyTotalReports) ?? 0;
  }

  static Future<void> setDarkMode(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyDarkMode, value);
  }

  static Future<bool> getDarkMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyDarkMode) ?? false;
  }
}
