import 'package:flutter/material.dart';

class LightConstants {
  // background color
  Color backgroundColor = const Color(0xFFF9FAFB);
  // color of book cards, bottomappbars, appbar widgets etc
  Color bookBackgroundColor = const Color(0xFFFFFFFF);
  // main button, text, few widgets color, brand color
  Color primaryButtonColor = const Color.fromARGB(255, 58, 91, 145);
  // soft gray for secondary buttons
  Color secondlyButtonColor = const Color(0xFFE5E7EB);
  // color of less important buttons like "عرض الكل"
  Color sideButtonColor = const Color(0xFF6B7280);
  // main color of majority of texts
  Color subtitleTextColor = const Color(0xFF374151);
  // color of less important text like عرض الكل, نسيت كلمة السر etc
  Color sideTextColor = const Color(0xFF6B7280);
}

class DarkConstants {
  Color backgroundColor = const Color(0xFF111827);
  Color bookBackgroundColor = const Color(0xFF1F2937);

  Color primaryButtonColor = const Color(0xFF3B82F6);
  Color secondlyButtonColor = const Color(0xFF3E4C59);
  Color sideButtonColor = const Color(0xFF9CA3AF);

  // Color mainTextColor = const Color(0xFF5E548E);
  Color subtitleTextColor = const Color(0xFF9CA3AF);
  Color sideTextColor = const Color(0xFF999999);
}

class AchievementIds {
  static const String fastReader = 'fast_reader';
  static const String firstBook = 'first_book';
  static const String genreExplorer = 'genre_explorer';
  static const String bookworm = 'bookworm';
  static const String streakMaster = 'streak_master';
  static const String pageTurner = 'page_turner';
  static const String timeKeeper = 'time_keeper';
  static const String collector = 'collector';
}
