import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'constants.dart';
import 'package:google_fonts/google_fonts.dart';

LightConstants light = LightConstants();
DarkConstants dark = DarkConstants();

ThemeData buildLightTheme(double scale) {
  return ThemeData(
    fontFamily: GoogleFonts.vazirmatn().fontFamily,
    brightness: Brightness.light,
    scaffoldBackgroundColor: light.backgroundColor,
    colorScheme: ColorScheme.light(
      primary: light.bookBackgroundColor,
    ),
    primaryColor: light.primaryButtonColor,
    iconButtonTheme: IconButtonThemeData(
      style: IconButton.styleFrom(padding: const EdgeInsets.all(8)),
    ),
    iconTheme: IconThemeData(
      color: light.primaryButtonColor,
      size: 24 * scale,
    ),
    appBarTheme: AppBarTheme(
      systemOverlayStyle: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      backgroundColor: light.bookBackgroundColor,
      titleTextStyle: TextStyle(
        color: light.subtitleTextColor,
        fontSize: 20 * scale,
        fontWeight: FontWeight.w600,
      ),
      elevation: 0,
    ),
    bottomAppBarTheme: BottomAppBarThemeData(
      color: light.bookBackgroundColor,
      elevation: 0,
      padding: EdgeInsets.zero,
    ),
    textTheme: TextTheme(
      headlineLarge: TextStyle(
        color: light.primaryButtonColor,
        fontSize: 28 * scale,
        fontWeight: FontWeight.bold,
      ),
      titleMedium: TextStyle(
        color: light.subtitleTextColor,
        fontSize: 20 * scale,
        fontWeight: FontWeight.w600,
      ),
      bodyMedium: TextStyle(
        color: light.subtitleTextColor,
        fontSize: 18 * scale,
      ),
      bodySmall: TextStyle(
        color: light.sideTextColor,
        fontSize: 15 * scale,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: light.primaryButtonColor,
        disabledBackgroundColor: Colors.grey.shade300,
        foregroundColor: Colors.white,
        disabledForegroundColor: Colors.grey.shade600,
        elevation: 8,
        textStyle: TextStyle(
          fontSize: 17 * scale,
          fontWeight: FontWeight.w600,
        ),
        fixedSize: const Size(double.maxFinite, 60),
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.all(light.subtitleTextColor),
      trackColor: WidgetStateProperty.all(light.sideTextColor),
      trackOutlineColor: WidgetStateProperty.all(Colors.grey.shade600),
    ),
    checkboxTheme: CheckboxThemeData(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(3),
      ),
      fillColor: WidgetStateProperty.all(light.primaryButtonColor),
      side: BorderSide(color: light.primaryButtonColor),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.grey.shade50,
      hintStyle: TextStyle(color: Colors.grey.shade600, fontSize: 15 * scale),
      labelStyle: TextStyle(color: Colors.grey.shade600, fontSize: 15 * scale),
      floatingLabelStyle: TextStyle(color: light.subtitleTextColor),
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade200),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: light.primaryButtonColor, width: 2),
      ),
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: light.primaryButtonColor,
      linearTrackColor: light.backgroundColor,
      borderRadius: BorderRadius.circular(4),
      linearMinHeight: 8,
      strokeWidth: 2,
    ),
    dropdownMenuTheme: DropdownMenuThemeData(
      menuStyle: MenuStyle(
        backgroundColor: WidgetStateProperty.all(light.backgroundColor),
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        elevation: WidgetStateProperty.all(4),
      ),
      textStyle: TextStyle(
        color: light.subtitleTextColor,
        fontSize: 16 * scale,
      ),
    ),
    cardTheme: CardThemeData(
      color: light.bookBackgroundColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: 4,
    ),
    dividerColor: Colors.grey.shade300,
  );
}

//
// DARK THEME
//

ThemeData buildDarkTheme(double scale) {
  return ThemeData(
    fontFamily: GoogleFonts.vazirmatn().fontFamily,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: dark.backgroundColor,
    colorScheme: ColorScheme.dark(
      primary: dark.bookBackgroundColor,
    ),
    primaryColor: dark.primaryButtonColor,
    iconButtonTheme: IconButtonThemeData(
      style: IconButton.styleFrom(padding: const EdgeInsets.all(8)),
    ),
    iconTheme: IconThemeData(
      color: dark.primaryButtonColor,
      size: 24 * scale,
    ),
    appBarTheme: AppBarTheme(
      systemOverlayStyle: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      backgroundColor: dark.bookBackgroundColor,
      titleTextStyle: TextStyle(
        color: dark.subtitleTextColor,
        fontSize: 20 * scale,
        fontWeight: FontWeight.w600,
      ),
      elevation: 0,
    ),
    bottomAppBarTheme: BottomAppBarThemeData(
      color: dark.bookBackgroundColor,
      elevation: 0,
      padding: EdgeInsets.zero,
    ),
    textTheme: TextTheme(
      headlineLarge: TextStyle(
        color: dark.primaryButtonColor,
        fontSize: 28 * scale,
        fontWeight: FontWeight.bold,
      ),
      titleMedium: TextStyle(
        color: dark.subtitleTextColor,
        fontSize: 20 * scale,
        fontWeight: FontWeight.w600,
      ),
      bodyMedium: TextStyle(
        color: dark.subtitleTextColor,
        fontSize: 18 * scale,
      ),
      bodySmall: TextStyle(
        color: dark.sideTextColor,
        fontSize: 15 * scale,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: dark.primaryButtonColor,
        disabledBackgroundColor: Colors.grey.shade600,
        foregroundColor: Colors.white,
        disabledForegroundColor: Colors.grey.shade300,
        elevation: 8,
        textStyle: TextStyle(
          fontSize: 17 * scale,
          fontWeight: FontWeight.w600,
        ),
        fixedSize: const Size(double.maxFinite, 60),
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.all(dark.subtitleTextColor),
      trackColor: WidgetStateProperty.all(dark.primaryButtonColor),
      trackOutlineColor: WidgetStateProperty.all(Colors.grey.shade300),
    ),
    checkboxTheme: CheckboxThemeData(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(3),
      ),
      fillColor: WidgetStateProperty.all(dark.primaryButtonColor),
      side: BorderSide(color: dark.primaryButtonColor),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: dark.bookBackgroundColor,
      hintStyle: TextStyle(color: dark.sideTextColor, fontSize: 15 * scale),
      labelStyle:
          TextStyle(color: dark.subtitleTextColor, fontSize: 15 * scale),
      floatingLabelStyle: TextStyle(color: dark.subtitleTextColor),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade800),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: dark.primaryButtonColor, width: 2),
      ),
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: dark.primaryButtonColor,
      linearTrackColor: dark.backgroundColor,
      borderRadius: BorderRadius.circular(4),
      linearMinHeight: 8,
      strokeWidth: 2,
    ),
    dropdownMenuTheme: DropdownMenuThemeData(
      menuStyle: MenuStyle(
        backgroundColor: WidgetStateProperty.all(dark.backgroundColor),
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        elevation: WidgetStateProperty.all(4),
      ),
      textStyle: TextStyle(
        color: dark.subtitleTextColor,
        fontSize: 16 * scale,
      ),
    ),
    cardTheme: CardThemeData(
      color: dark.bookBackgroundColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: 4,
    ),
    dividerColor: Colors.grey.shade800,
  );
}
