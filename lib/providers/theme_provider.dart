import 'package:flutter/material.dart';
import 'shared_preferences.dart';

class ThemeProvider with ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;

  ThemeMode get themeMode => _themeMode;

  // Load theme from SharedPreferences
  Future<void> loadTheme() async {
    bool isDark = await SharedPref.isDarkMode();
    _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  void toggleTheme(bool isOn) {
    _themeMode = isOn ? ThemeMode.dark : ThemeMode.light;
    SharedPref.setDarkMode(isOn);
    notifyListeners();
  }
}
