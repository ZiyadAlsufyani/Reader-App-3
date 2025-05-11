import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reader_app/providers/theme_provider.dart';

class ThemeModeToggle extends StatefulWidget {
  const ThemeModeToggle({super.key});

  @override
  State<ThemeModeToggle> createState() => _ThemeModeToggleState();
}

class _ThemeModeToggleState extends State<ThemeModeToggle> {
  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          themeProvider.isDarkMode ? 'الوضع الليلي' : 'الوضع النهاري',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        Switch(
          value: themeProvider.isDarkMode,
          onChanged: (value) => themeProvider.toggleTheme(value),
        ),
      ],
    );
  }
}
