import 'package:flutter/material.dart';

class LightConstants {
  Color backgroundColor = const Color(0xFFF9FAFB); // very light gray background
  Color bookBackgroundColor =
      const Color(0xFFFFFFFF); // white for cards/containers

  Color primaryButtonColor =
      const Color(0xFF3B82F6); // same blue as dark (brand color)
  Color secondlyButtonColor =
      const Color(0xFFE5E7EB); // soft gray for secondary buttons
  Color sideButtonColor = const Color(0xFF6B7280); // medium gray

  Color subtitleTextColor = const Color(0xFF374151); // dark gray for main text
  Color sideTextColor =
      const Color(0xFF6B7280); // lighter gray for hints/side text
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
