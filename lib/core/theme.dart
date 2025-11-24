import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'constants.dart';
import 'package:google_fonts/google_fonts.dart';

LightConstants light = LightConstants();
DarkConstants dark = DarkConstants();

// LIGHT THEME MODE
final ThemeData lightTheme = ThemeData(
  fontFamily: GoogleFonts.vazirmatn().fontFamily,
  brightness: Brightness.light,
  // scaffoldBackgroundColor is used to design the background of the app
  scaffoldBackgroundColor: light.backgroundColor,
  // colorScheme is used to color center, padding, containers, etc in the app
  colorScheme: ColorScheme.light(
    primary: light.bookBackgroundColor,
  ),
  // primaryColor is used to design the main color of the app (ex: buttons, icons, etc)
  primaryColor: light.primaryButtonColor, // buttons
  // iconButtonTheme is used to design the icons button area (not the icon itself)
  iconButtonTheme: IconButtonThemeData(
    style: IconButton.styleFrom(
      padding: const EdgeInsets.all(8),
    ),
  ),
  // iconTheme is used to design the icon itself
  iconTheme: IconThemeData(
    color: light.primaryButtonColor, // icon color
    size: 24, // icon size
  ),

  appBarTheme: AppBarTheme(
    systemOverlayStyle: SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
    backgroundColor: light.bookBackgroundColor,
    titleTextStyle: TextStyle(
      color: light.subtitleTextColor,
      fontSize: 20,
      fontWeight: FontWeight.w600,
    ),
    elevation: 0,
  ),
  // bottomAppBarTheme is used to design bottom navigation bar
  bottomAppBarTheme: BottomAppBarThemeData(
    color: light.bookBackgroundColor,
    elevation: 0,
    padding: EdgeInsets.zero,
  ),
  textTheme: TextTheme(
    // headlineLarge is used for large headline (ex: welcoming, boardingpage)
    headlineLarge: TextStyle(
        color: light.primaryButtonColor,
        fontSize: 28,
        fontWeight: FontWeight.bold),
    // headlineMedium is used for medium titles under large headling (ex: streak)
    // headlineMedium: TextStyle(
    //     color: Color(light.subtitleTextColor), fontSize: 22, fontWeight: FontWeight.normal),
    // // headlineSmall is used for small titles in app bar (ex: profile, settings, etc)
    // headlineSmall: TextStyle(
    //     color: Color(light.subtitleTextColor), fontSize: 20, fontWeight: FontWeight.normal),
    // titleMedium is used for medium titles (ex: الرائجة) or titles above widgets
    titleMedium: TextStyle(
        color: light.subtitleTextColor,
        fontSize: 20,
        fontWeight: FontWeight.w600),
    // bodyLarge used for normal but a bit bigger texts (ex: book content, sentences in widgets, etc)
    // bodyLarge: TextStyle(
    //     color: Color(light.subtitleTextColor), fontSize: 18, fontWeight: FontWeight.bold),
    // bodyMedium used for normal texts (ex: book content, sentences in widgets, etc)
    bodyMedium: TextStyle(color: light.subtitleTextColor, fontSize: 18),
    // bodySmall used for small side texts (ex: عرض الكل, اسم الكاتب, etc)
    bodySmall: TextStyle(color: light.sideTextColor, fontSize: 15),
  ),
  // elevated button theme
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: light.primaryButtonColor,
      disabledBackgroundColor: Colors.grey.shade300,
      foregroundColor: Colors.white,
      disabledForegroundColor: Colors.grey.shade600,
      elevation: 8,
      textStyle: TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      ),
      fixedSize: Size(double.maxFinite, 60),
      padding: EdgeInsets.symmetric(vertical: 14, horizontal: 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
  ),
  // Switch Theme
  switchTheme: SwitchThemeData(
    thumbColor: WidgetStateProperty.all(light.subtitleTextColor),
    trackColor: WidgetStateProperty.all(light.sideTextColor),
    trackOutlineColor: WidgetStateProperty.all(Colors.grey.shade600),
  ),
  // check box theme
  checkboxTheme: CheckboxThemeData(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(3),
      ),
      fillColor: WidgetStateProperty.all(light.primaryButtonColor),
      side: BorderSide(color: light.primaryButtonColor)),
  // this is the input decoration theme
  inputDecorationTheme: InputDecorationTheme(
    floatingLabelBehavior: FloatingLabelBehavior.auto,
    filled: true,
    fillColor: Colors.grey.shade50,
    labelStyle: TextStyle(color: Colors.grey.shade600, fontSize: 15),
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
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: Colors.red, width: 1),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: Colors.red, width: 2),
    ),
  ),
  // progressIndicatorTheme for loading indicators
  progressIndicatorTheme: ProgressIndicatorThemeData(
      color: light.primaryButtonColor,
      linearTrackColor: light.backgroundColor,
      borderRadius: BorderRadius.circular(4),
      linearMinHeight: 8,
      strokeWidth: 2),
<<<<<<< HEAD
  // card theme
  cardTheme: CardTheme(
=======
  cardTheme: CardThemeData(
>>>>>>> 6f2fcfd59eb827a3a8333190f077f4f7abd77d46
    color: light.bookBackgroundColor,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
    ),
    elevation: 4,
  ),
  cardColor: light.bookBackgroundColor,
  dividerColor: Colors.grey.shade300,
);
//
//
//
//
// DARK THEME MODE
//
//
//
//
final ThemeData darkTheme = ThemeData(
  fontFamily: GoogleFonts.vazirmatn().fontFamily,
  brightness: Brightness.dark,
  // scaffoldBackgroundColor is used to design the background of the app
  scaffoldBackgroundColor: dark.backgroundColor,
  // colorScheme is used to color center, padding, containers, etc in the app
  colorScheme: ColorScheme.dark(
    primary: dark.bookBackgroundColor,
  ),
  // primaryColor is used to design the main color of the app (ex: buttons, icons, etc)
  primaryColor: dark.primaryButtonColor, // buttons
  // iconButtonTheme is used to design the icons button area (not the icon itself)
  iconButtonTheme: IconButtonThemeData(
    style: IconButton.styleFrom(
      padding: const EdgeInsets.all(8),
    ),
  ),
  // iconTheme is used to design the icon itself
  iconTheme: IconThemeData(
    color: dark.primaryButtonColor, // icon color
    size: 24, // icon size
  ),

  appBarTheme: AppBarTheme(
    systemOverlayStyle: SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
    backgroundColor: dark.bookBackgroundColor,
    titleTextStyle: TextStyle(
      color: dark.subtitleTextColor,
      fontSize: 20,
      fontWeight: FontWeight.w600,
    ),
    elevation: 0,
  ),
  // bottomAppBarTheme is used to design bottom navigation bar
  bottomAppBarTheme: BottomAppBarThemeData(
    color: dark.bookBackgroundColor,
    elevation: 0,
    padding: EdgeInsets.zero,
  ),
  textTheme: TextTheme(
    // headlineLarge is used for large headline (ex: welcoming, boardingpage)
    headlineLarge: TextStyle(
        color: dark.primaryButtonColor,
        fontSize: 28,
        fontWeight: FontWeight.bold),
    // headlineMedium is used for medium titles under large headling (ex: streak)
    // headlineMedium: TextStyle(
    //     color: Color(dark.subtitleTextColor), fontSize: 22, fontWeight: FontWeight.normal),
    // // headlineSmall is used for small titles in app bar (ex: profile, settings, etc)
    // headlineSmall: TextStyle(
    //     color: Color(dark.subtitleTextColor), fontSize: 20, fontWeight: FontWeight.normal),
    // titleMedium is used for medium titles (ex: الرائجة) or titles above widgets
    titleMedium: TextStyle(
        color: dark.subtitleTextColor,
        fontSize: 20,
        fontWeight: FontWeight.w600),
    // bodyLarge used for normal but a bit bigger texts (ex: book content, sentences in widgets, etc)
    // bodyLarge: TextStyle(
    //     color: Color(dark.subtitleTextColor), fontSize: 18, fontWeight: FontWeight.bold),
    // bodyMedium used for normal texts (ex: book content, sentences in widgets, etc)
    bodyMedium: TextStyle(color: dark.subtitleTextColor, fontSize: 18),
    // bodySmall used for small side texts (ex: عرض الكل, اسم الكاتب, etc)
    bodySmall: TextStyle(color: dark.sideTextColor, fontSize: 15),
  ),
  // elevated button theme
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: dark.primaryButtonColor,
      disabledBackgroundColor: Colors.grey.shade600,
      foregroundColor: Colors.white,
      disabledForegroundColor: Colors.grey.shade300,
      elevation: 8,
      textStyle: TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      ),
      fixedSize: Size(double.maxFinite, 60),
      padding: EdgeInsets.symmetric(vertical: 14, horizontal: 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
  ),
  // Switch Theme
  switchTheme: SwitchThemeData(
    thumbColor: WidgetStateProperty.all(dark.subtitleTextColor),
    trackColor: WidgetStateProperty.all(dark.primaryButtonColor),
    trackOutlineColor: WidgetStateProperty.all(Colors.grey.shade300),
  ),
  // check box theme
  checkboxTheme: CheckboxThemeData(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(3),
      ),
      fillColor: WidgetStateProperty.all(dark.primaryButtonColor),
      side: BorderSide(color: dark.primaryButtonColor)),
  // this is the input decoration theme
  inputDecorationTheme: InputDecorationTheme(
    floatingLabelBehavior: FloatingLabelBehavior.auto,
    filled: true,
    fillColor: dark.bookBackgroundColor,
    labelStyle: TextStyle(color: dark.subtitleTextColor, fontSize: 15),
    floatingLabelStyle: TextStyle(color: dark.subtitleTextColor),
    contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: Colors.grey.shade800),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: dark.primaryButtonColor, width: 2),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: Colors.red, width: 1),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: Colors.red, width: 2),
    ),
  ),
  // progressIndicatorTheme for loading indicators
  progressIndicatorTheme: ProgressIndicatorThemeData(
      color: dark.primaryButtonColor,
      linearTrackColor: dark.backgroundColor,
      borderRadius: BorderRadius.circular(4),
      linearMinHeight: 8,
      strokeWidth: 2),
<<<<<<< HEAD
  // card theme
  cardTheme: CardTheme(
=======
  cardTheme: CardThemeData(
>>>>>>> 6f2fcfd59eb827a3a8333190f077f4f7abd77d46
    color: dark.bookBackgroundColor,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
    ),
    elevation: 4,
  ),
  cardColor: dark.bookBackgroundColor,
  dividerColor: Colors.grey.shade800,
);