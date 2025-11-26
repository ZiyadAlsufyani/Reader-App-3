import 'package:flutter/material.dart';
import 'package:reader_app/providers/shared_preferences.dart';

class FontSizeProvider extends ChangeNotifier {
  double _fontSize = 1.0;

  double get fontSize => _fontSize;

  Future<void> loadFontSize() async {
    _fontSize = await SharedPref.getFontSize();
    notifyListeners();
  }

  Future<void> setFontSize(double value) async {
    _fontSize = value;
    await SharedPref.setFontSize(value);
    notifyListeners();
  }
}
