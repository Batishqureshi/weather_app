import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Provider class for changing the app's theme

class ThemeProvider with ChangeNotifier{
  bool _isDarkMode;


  ThemeProvider({required bool isDarkMode}) : _isDarkMode = isDarkMode;

  bool get isDarkMode => _isDarkMode;

  ThemeMode get themeMode => _isDarkMode ? ThemeMode.dark : ThemeMode.light;

  void toggleTheme()async {
    _isDarkMode = !_isDarkMode;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDarkMode', _isDarkMode);
    notifyListeners();
  }

}