// lib/providers/theme_provider.dart
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  bool _isDark = false;
  static const String _key = 'isDarkMode';

  bool get isDark => _isDark;

  ThemeProvider() {
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    _isDark = prefs.getBool(_key) ?? false;
    notifyListeners();
  }

  Future<void> toggleTheme() async {
    _isDark = !_isDark;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_key, _isDark);
    notifyListeners();
  }

  ThemeData get currentTheme => _isDark ? _darkTheme : _lightTheme;

  static final ThemeData _lightTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: const Color(0xFFF1F1F1),
    primaryColor: const Color(0xFF1E1E1E),
    cardColor: const Color(0xFFFFFFFF),
    canvasColor: const Color(0xFF424242),
    hintColor: const Color(0xFFFF6B6B),
    fontFamily: 'Roboto',
  );

  static final ThemeData _darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF121212),
    primaryColor: const Color(0xFF121212),
    cardColor: const Color(0xFF1E1E1E),
    canvasColor: const Color(0xFF2C2C2C),
    hintColor: const Color(0xFF4ECDC4),
    fontFamily: 'Roboto',
  );
}
