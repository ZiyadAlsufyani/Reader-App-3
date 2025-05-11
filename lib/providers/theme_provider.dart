import 'package:flutter/material.dart';

class ThemeProvider with ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light; // default theme is light

  ThemeMode get themeMode => _themeMode; // getter for themeMode

  bool get isDarkMode =>
      _themeMode == ThemeMode.dark; // check if dark mode is enabled

  void toggleTheme(bool isOn) {
    // toggle theme based on the switch in profile screen
    _themeMode = isOn ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }
}
