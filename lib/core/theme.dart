import 'package:flutter/material.dart';
import 'constants.dart';
import 'package:google_fonts/google_fonts.dart';

// LIGHT THEME MODE
final ThemeData lightTheme = ThemeData(
  fontFamily: GoogleFonts.vazirmatn().fontFamily,
  brightness: Brightness.light,
  // scaffoldBackgroundColor is used to design the background of the app
  scaffoldBackgroundColor: const Color(0xFFFAF9F6),
  // colorScheme is used to color center, padding, containers, etc in the app
  colorScheme: ColorScheme.light(
    primary: Color(0xFFE9E7DF),
  ),
  // primaryColor is used to design the main color of the app (ex: buttons, icons, etc)
  primaryColor: const Color(0xFF3E4C59), // buttons
  // iconButtonTheme is used to design the icons button area (not the icon itself)
  iconButtonTheme: IconButtonThemeData(
    style: IconButton.styleFrom(
      padding: const EdgeInsets.all(8),
    ),
  ),
  // iconTheme is used to design the icon itself
  iconTheme: IconThemeData(
    color: const Color(0xFF3E4C59), // icon color
    size: 24, // icon size
  ),
  appBarTheme: AppBarTheme(
    backgroundColor: Color(0xFFFAF9F6),
    titleTextStyle: TextStyle(
      color: Color(0xFF323232),
      fontSize: 20,
      fontWeight: FontWeight.w600,
    ),
    elevation: 0,
  ),
  // bottomAppBarTheme is used to design bottom navigation bar
  bottomAppBarTheme: BottomAppBarTheme(
    color: const Color(0xFFFAF9F6),
    elevation: 0,
  ),
  textTheme: const TextTheme(
    // headlineLarge is used for large headline (ex: welcoming, boardingpage)
    headlineLarge: TextStyle(
        color: Color(0xFF3E4C59), fontSize: 28, fontWeight: FontWeight.bold),
    // headlineMedium is used for medium titles under large headling (ex: streak)
    // headlineMedium: TextStyle(
    //     color: Color(0xFF323232), fontSize: 22, fontWeight: FontWeight.normal),
    // // headlineSmall is used for small titles in app bar (ex: profile, settings, etc)
    // headlineSmall: TextStyle(
    //     color: Color(0xFF323232), fontSize: 20, fontWeight: FontWeight.normal),
    // titleMedium is used for medium titles (ex: الرائجة) or titles above widgets
    titleMedium: TextStyle(
        color: Color(0xFF323232), fontSize: 20, fontWeight: FontWeight.w600),
    // bodyLarge used for normal but a bit bigger texts (ex: book content, sentences in widgets, etc)
    // bodyLarge: TextStyle(
    //     color: Color(0xFF323232), fontSize: 18, fontWeight: FontWeight.bold),
    // bodyMedium used for normal texts (ex: book content, sentences in widgets, etc)
    bodyMedium: TextStyle(color: Color(0xFF323232), fontSize: 18),
    // bodySmall used for small side texts (ex: عرض الكل, اسم الكاتب, etc)
    bodySmall: TextStyle(color: Color(0xFF808080), fontSize: 16),
  ),
  // elevated button theme
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: Color(0xFF3E4C59),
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
  // check box theme
  checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.all(const Color(0xFF3E4C59)),
      side: BorderSide(color: const Color(0xFF3E4C59))),
  // this is the input decoration theme
  inputDecorationTheme: InputDecorationTheme(
    floatingLabelBehavior: FloatingLabelBehavior.auto,
    filled: true,
    fillColor: Colors.white,
    labelStyle: TextStyle(color: Color(0xFF323232)),
    floatingLabelStyle: TextStyle(color: Color(0xFF323232)),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(color: Colors.grey),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: const BorderSide(color: Color(0xFF3E4C59), width: 2),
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
    color: const Color(0xFF3E4C59),
    linearTrackColor: const Color(0xFFFAF9F6),
    borderRadius: BorderRadius.circular(4),
    linearMinHeight: 8,
  ),
  cardColor: const Color(0xFFE9E7DF),
  dividerColor: Colors.grey.shade300,
);
//
// DARK THEME MODE
//
final ThemeData darkTheme = ThemeData(
  fontFamily: GoogleFonts.vazirmatn().fontFamily,
  brightness: Brightness.dark,
  // scaffoldBackgroundColor is used to design the background of the app
  scaffoldBackgroundColor: const Color(0xFF222831),
  // colorScheme is used to color center, padding, containers, etc in the app
  colorScheme: ColorScheme.dark(
    primary: Color(0xFF393E46),
  ),
  // primaryColor is used to design the main color of the app (ex: buttons, icons, etc)
  primaryColor: const Color(0xFF6F8AA3),
  // iconButtonTheme is used to design the icons button area (not the icon itself)
  iconButtonTheme: IconButtonThemeData(
    style: IconButton.styleFrom(
      padding: const EdgeInsets.all(8),
    ),
  ),
  // iconTheme is used to design the icon itself
  iconTheme: IconThemeData(
    color: const Color(0xFF6F8AA3), // icon color
    size: 24, // icon size
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFF222831),
    elevation: 0,
    titleTextStyle: TextStyle(
      color: Color(0xFFCCCCCC),
      fontSize: 20,
      fontWeight: FontWeight.w600,
    ),
  ),
  // bottomAppBarTheme is used to design bottom navigation bar
  bottomAppBarTheme: BottomAppBarTheme(
    color: const Color(0xFF222831),
    elevation: 0,
  ),
  textTheme: const TextTheme(
    // headlineLarge is used for large headline (ex: welcoming, boardingpage)
    headlineLarge: TextStyle(
        color: Color(0xFF90AACC), fontSize: 28, fontWeight: FontWeight.bold),
    // headlineMedium is used for medium titles under large headling (ex: streak)
    // headlineMedium: TextStyle(
    //     color: Color(0xFFCCCCCC), fontSize: 22, fontWeight: FontWeight.normal),
    // headlineSmall is used for small titles in app bar (ex: profile, settings, etc)
    // headlineSmall: TextStyle(
    //     color: Color(0xFFCCCCCC), fontSize: 20, fontWeight: FontWeight.normal),
    // titleMedium is used for medium titles (ex: الرائجة) or titles above widgets
    titleMedium: TextStyle(
        color: Color(0xFFCCCCCC), fontSize: 20, fontWeight: FontWeight.w600),
    // bodyLarge used for normal but a bit bigger texts (ex: book content, sentences in widgets, etc)
    // bodyLarge: TextStyle(
    //     color: Color(0xFFCCCCCC), fontSize: 18, fontWeight: FontWeight.normal),
    // bodyMedium used for normal texts (ex: book content, sentences in widgets, etc)
    bodyMedium: TextStyle(color: Color(0xFFCCCCCC), fontSize: 18),
    // bodySmall used for small side texts (ex: عرض الكل, اسم الكاتب, etc)
    bodySmall: TextStyle(color: Color(0xFF999999), fontSize: 16),
  ),
  // elevated button theme
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: Color(0xFF3E4C59),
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
  // check box theme
  checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.all(const Color(0xFF6F8AA3)),
      side: BorderSide(color: const Color(0xFF6F8AA3))),
  // this is the input decoration theme
  inputDecorationTheme: InputDecorationTheme(
    floatingLabelBehavior: FloatingLabelBehavior.auto,
    filled: false,
    fillColor: Colors.white,
    labelStyle: TextStyle(color: Color(0xFFCCCCCC)),
    floatingLabelStyle: TextStyle(color: Color(0xFFCCCCCC)),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(color: Colors.grey),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: const BorderSide(color: Color(0xFF3E4C59), width: 2),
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
    color: const Color(0xFF6F8AA3),
    linearTrackColor: const Color(0xFF222831),
    borderRadius: BorderRadius.circular(4),
    linearMinHeight: 8,
  ),
  cardColor: const Color(0xFF2C2C2E),
  dividerColor: Colors.grey.shade700,
);

//
// DARK THEME MODE (ALTERNATIVE VERSION) BLUE
//

// final ThemeData darkTheme = ThemeData(
//   fontFamily: 'Cairo',
//   brightness: Brightness.dark,
//   // scaffoldBackgroundColor is used to design the background of the app
//   scaffoldBackgroundColor: const Color(0xFF0D1B2A),
//   // colorScheme is used to color center, padding, containers, etc in the app
//   colorScheme: ColorScheme.dark(
//     primary: Color.fromARGB(255, 27, 38, 59),
//   ),
//   // primaryColor is used to design the main color of the app (ex: buttons, icons, etc)
//   primaryColor: const Color.fromARGB(255, 65, 90, 119),
//   // iconButtonTheme is used to design the icons button area (not the icon itself)
//   iconButtonTheme: IconButtonThemeData(
//     style: IconButton.styleFrom(
//       padding: const EdgeInsets.all(8),
//     ),
//   ),
//   // iconTheme is used to design the icon itself
//   iconTheme: IconThemeData(
//     color: const Color.fromARGB(255, 65, 90, 119), // icon color
//     size: 24, // icon size
//   ),
//   appBarTheme: const AppBarTheme(
//     backgroundColor: Color.fromARGB(255, 13, 27, 42),
//     elevation: 0,
//   ),
//   // bottomAppBarTheme is used to design bottom navigation bar
//   bottomAppBarTheme: BottomAppBarTheme(
//     color: const Color.fromARGB(255, 13, 27, 42),
//     elevation: 0,
//   ),
//   textTheme: const TextTheme(
//     // headlineLarge is used for large headline (ex: welcoming, boardingpage)
//     headlineLarge: TextStyle(
//         color: Color.fromARGB(255, 144, 170, 204),
//         fontSize: 26,
//         fontWeight: FontWeight.bold),
//     // headlineMedium is used for medium titles under large headling (ex: streak)
//     headlineMedium: TextStyle(
//         color: Color.fromARGB(255, 224, 225, 221),
//         fontSize: 22,
//         fontWeight: FontWeight.normal),
//     // headlineSmall is used for small titles in app bar (ex: profile, settings, etc)
//     headlineSmall: TextStyle(
//         color: Color.fromARGB(255, 224, 225, 221),
//         fontSize: 20,
//         fontWeight: FontWeight.normal),
//     // titleMedium is used for medium titles (ex: الرائجة) or titles above widgets
//     titleMedium: TextStyle(
//         color: Color.fromARGB(255, 144, 170, 204),
//         fontSize: 18,
//         fontWeight: FontWeight.bold),
//     // bodyMedium used for normal texts (ex: book content, sentences in widgets, etc)
//     bodyMedium:
//         TextStyle(color: Color.fromARGB(255, 224, 225, 221), fontSize: 16),
//     // bodySmall used for small side texts (ex: عرض الكل, اسم الكاتب, etc)
//     bodySmall: TextStyle(color: Color(0xFF999999), fontSize: 14),
//   ),
//   elevatedButtonTheme: ElevatedButtonThemeData(
//     style: ElevatedButton.styleFrom(
//       backgroundColor: Color.fromARGB(255, 65, 90, 119),
//       foregroundColor: Colors.white,
//       padding: EdgeInsets.symmetric(vertical: 14, horizontal: 24),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//     ),
//   ),
//   // progressIndicatorTheme for loading indicators
//   progressIndicatorTheme: ProgressIndicatorThemeData(
//     color: const Color(0xFF6F8AA3),
//     linearTrackColor: const Color.fromARGB(255, 13, 27, 42),
//     borderRadius: BorderRadius.circular(4),
//     linearMinHeight: 8,
//   ),
//   cardColor: const Color(0xFF2C2C2E),
//   dividerColor: Colors.grey.shade700,
// );
