import 'package:flutter/material.dart';
import '../constants/constants.dart';

final ThemeData appTheme = ThemeData(
  fontFamily: 'Cairo',
  scaffoldBackgroundColor: Constants.backgroundColor,
  colorScheme: ColorScheme.fromSeed(
    seedColor: Constants.primaryButtonColor,
    primary: Constants.primaryButtonColor,
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: Colors.white,
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: Colors.grey.shade300),
    ),
  ),
  checkboxTheme: CheckboxThemeData(
    fillColor: WidgetStateProperty.all(Constants.primaryButtonColor),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: Constants.primaryButtonColor,
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.symmetric(vertical: 16),
    ),
  ),
);
