import 'package:flutter/material.dart';

class ThemeModeToggle extends StatefulWidget {
  const ThemeModeToggle({super.key});

  @override
  State<ThemeModeToggle> createState() => _ThemeModeToggleState();
}

class _ThemeModeToggleState extends State<ThemeModeToggle> {
  bool isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          isDarkMode ? 'الوضع الليلي' : 'الوضع النهاري',
          style: const TextStyle(fontSize: 16),
        ),
        Switch(
          value: isDarkMode,
          onChanged: (value) {
            setState(() {
              isDarkMode = value;
            });
          },
        ),
      ],
    );
  }
}
