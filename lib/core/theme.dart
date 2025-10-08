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
  bottomAppBarTheme: BottomAppBarTheme(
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
    bodySmall: TextStyle(color: light.sideTextColor, fontSize: 16),
  ),
  // elevated button theme
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: light.primaryButtonColor,
      foregroundColor: Colors.white,
      elevation: 8,
      textStyle: TextStyle(
        fontSize: 18,
        color: Colors.white,
      ),
      padding: EdgeInsets.symmetric(vertical: 14, horizontal: 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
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
      fillColor: WidgetStateProperty.all(light.primaryButtonColor),
      side: BorderSide(color: light.primaryButtonColor)),
  // this is the input decoration theme
  inputDecorationTheme: InputDecorationTheme(
    floatingLabelBehavior: FloatingLabelBehavior.auto,
    filled: true,
    fillColor: Colors.white,
    labelStyle: TextStyle(color: light.subtitleTextColor),
    floatingLabelStyle: TextStyle(color: light.subtitleTextColor),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(color: Colors.grey.shade300),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(color: light.primaryButtonColor, width: 2),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: const BorderSide(color: Colors.red),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: const BorderSide(color: Colors.red),
    ),
  ),
  // progressIndicatorTheme for loading indicators
  progressIndicatorTheme: ProgressIndicatorThemeData(
    color: light.primaryButtonColor,
    linearTrackColor: light.bookBackgroundColor,
    borderRadius: BorderRadius.circular(4),
    linearMinHeight: 8,
  ),
  cardTheme: CardTheme(
    color: light.bookBackgroundColor,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
      side: BorderSide(color: Colors.grey.shade300, width: 1),
    ),
    elevation: 0,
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
  bottomAppBarTheme: BottomAppBarTheme(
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
    bodySmall: TextStyle(color: dark.sideTextColor, fontSize: 16),
  ),
  // elevated button theme
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: dark.primaryButtonColor,
      foregroundColor: Colors.white,
      elevation: 8,
      textStyle: TextStyle(
        fontSize: 18,
        color: Colors.white,
      ),
      padding: EdgeInsets.symmetric(vertical: 14, horizontal: 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
  ),
  // Switch Theme
  switchTheme: SwitchThemeData(
    thumbColor: WidgetStateProperty.all(dark.subtitleTextColor),
    trackColor: WidgetStateProperty.all(dark.primaryButtonColor),
  ),
  // check box theme
  checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.all(dark.primaryButtonColor),
      side: BorderSide(color: dark.primaryButtonColor)),
  // this is the input decoration theme
  inputDecorationTheme: InputDecorationTheme(
    floatingLabelBehavior: FloatingLabelBehavior.auto,
    filled: true,
    fillColor: dark.bookBackgroundColor,
    labelStyle: TextStyle(color: dark.subtitleTextColor),
    floatingLabelStyle: TextStyle(color: dark.subtitleTextColor),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(color: Colors.grey.shade800),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(color: dark.primaryButtonColor, width: 2),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: const BorderSide(color: Colors.red),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: const BorderSide(color: Colors.red),
    ),
  ),
  // progressIndicatorTheme for loading indicators
  progressIndicatorTheme: ProgressIndicatorThemeData(
    color: dark.primaryButtonColor,
    linearTrackColor: dark.bookBackgroundColor,
    borderRadius: BorderRadius.circular(4),
    linearMinHeight: 8,
  ),
  cardTheme: CardTheme(
    color: dark.bookBackgroundColor,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
      side: BorderSide(color: Colors.grey.shade800, width: 1),
    ),
    elevation: 0,
  ),
  cardColor: dark.bookBackgroundColor,
  dividerColor: Colors.grey.shade800,
);

// final ThemeData darkTheme = ThemeData(
//   fontFamily: GoogleFonts.vazirmatn().fontFamily,
//   brightness: Brightness.dark,
//   // scaffoldBackgroundColor is used to design the background of the app
//   scaffoldBackgroundColor: const Color(0xFF222831),
//   // colorScheme is used to color center, padding, containers, etc in the app
//   colorScheme: ColorScheme.dark(
//     primary: Color(0xFF393E46),
//   ),
//   // primaryColor is used to design the main color of the app (ex: buttons, icons, etc)
//   primaryColor: const Color(0xFF6F8AA3),
//   // iconButtonTheme is used to design the icons button area (not the icon itself)
//   iconButtonTheme: IconButtonThemeData(
//     style: IconButton.styleFrom(
//       padding: const EdgeInsets.all(8),
//     ),
//   ),
//   // iconTheme is used to design the icon itself
//   iconTheme: IconThemeData(
//     color: const Color(0xFF6F8AA3), // icon color
//     size: 24, // icon size
//   ),
//   appBarTheme: const AppBarTheme(
//     backgroundColor: Color(0xFF222831),
//     elevation: 0,
//     titleTextStyle: TextStyle(
//       color: Color(0xFFCCCCCC),
//       fontSize: 20,
//       fontWeight: FontWeight.w600,
//     ),
//   ),
//   // bottomAppBarTheme is used to design bottom navigation bar
//   bottomAppBarTheme: BottomAppBarTheme(
//     color: const Color(0xFF222831),
//     elevation: 0,
//     padding: EdgeInsets.zero,
//   ),
//   textTheme: const TextTheme(
//     // headlineLarge is used for large headline (ex: welcoming, boardingpage)
//     headlineLarge: TextStyle(
//         color: Color(0xFF90AACC), fontSize: 28, fontWeight: FontWeight.bold),
//     // headlineMedium is used for medium titles under large headling (ex: streak)
//     // headlineMedium: TextStyle(
//     //     color: Color(0xFFCCCCCC), fontSize: 22, fontWeight: FontWeight.normal),
//     // headlineSmall is used for small titles in app bar (ex: profile, settings, etc)
//     // headlineSmall: TextStyle(
//     //     color: Color(0xFFCCCCCC), fontSize: 20, fontWeight: FontWeight.normal),
//     // titleMedium is used for medium titles (ex: الرائجة) or titles above widgets
//     titleMedium: TextStyle(
//         color: Color(0xFFCCCCCC), fontSize: 20, fontWeight: FontWeight.w600),
//     // bodyLarge used for normal but a bit bigger texts (ex: book content, sentences in widgets, etc)
//     // bodyLarge: TextStyle(
//     //     color: Color(0xFFCCCCCC), fontSize: 18, fontWeight: FontWeight.normal),
//     // bodyMedium used for normal texts (ex: book content, sentences in widgets, etc)
//     bodyMedium: TextStyle(color: Color(0xFFCCCCCC), fontSize: 18),
//     // bodySmall used for small side texts (ex: عرض الكل, اسم الكاتب, etc)
//     bodySmall: TextStyle(color: Color(0xFF999999), fontSize: 16),
//   ),
//   // elevated button theme
//   elevatedButtonTheme: ElevatedButtonThemeData(
//     style: ElevatedButton.styleFrom(
//       backgroundColor: light.primaryButtonColor,
//       foregroundColor: Colors.white,
//       elevation: 8,
//       textStyle: TextStyle(
//         fontSize: 18,
//         color: Colors.white,
//       ),
//       padding: EdgeInsets.symmetric(vertical: 14, horizontal: 24),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//     ),
//   ),
//   // check box theme
//   checkboxTheme: CheckboxThemeData(
//       fillColor: WidgetStateProperty.all(const Color(0xFF6F8AA3)),
//       side: BorderSide(color: const Color(0xFF6F8AA3))),
//   // this is the input decoration theme
//   inputDecorationTheme: InputDecorationTheme(
//     floatingLabelBehavior: FloatingLabelBehavior.auto,
//     filled: false,
//     fillColor: Colors.white,
//     labelStyle: TextStyle(color: Color(0xFFCCCCCC)),
//     floatingLabelStyle: TextStyle(color: Color(0xFFCCCCCC)),
//     contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//     enabledBorder: OutlineInputBorder(
//       borderRadius: BorderRadius.circular(14),
//       borderSide: BorderSide(color: Colors.grey),
//     ),
//     focusedBorder: OutlineInputBorder(
//       borderRadius: BorderRadius.circular(14),
//       borderSide: BorderSide(color: dark.primaryButtonColor, width: 2),
//     ),
//     errorBorder: OutlineInputBorder(
//       borderRadius: BorderRadius.circular(14),
//       borderSide: const BorderSide(color: Colors.red),
//     ),
//     focusedErrorBorder: OutlineInputBorder(
//       borderRadius: BorderRadius.circular(14),
//       borderSide: const BorderSide(color: Colors.red),
//     ),
//   ),
//   // progressIndicatorTheme for loading indicators
//   progressIndicatorTheme: ProgressIndicatorThemeData(
//     color: const Color(0xFF6F8AA3),
//     linearTrackColor: const Color(0xFF222831),
//     borderRadius: BorderRadius.circular(4),
//     linearMinHeight: 8,
//   ),
//   cardColor: const Color(0xFF2C2C2E),
//   dividerColor: Colors.grey.shade700,
// );
