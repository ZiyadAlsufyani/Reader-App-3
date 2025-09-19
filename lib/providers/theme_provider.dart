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

  // Toggle theme and save to SharedPreferences
  void toggleTheme(bool isOn) {
    _themeMode = isOn ? ThemeMode.dark : ThemeMode.light;
    SharedPref.setDarkMode(isOn);
    notifyListeners();
  }

  // Get the main page image based on light/dark themes
  String get themeImage {
    return _themeMode == ThemeMode.dark
        ? 'assets/illustrations/nightbeach1.png'
        : 'assets/illustrations/pinkocean.png';
  }
}
