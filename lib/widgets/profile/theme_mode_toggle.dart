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
    bool isDarkMode = themeProvider.themeMode == ThemeMode.dark;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          isDarkMode ? 'الوضع الليلي' : 'الوضع النهاري',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        Transform.scale(
          scale: 1.1,
          child: Switch(
            value: isDarkMode,
            onChanged: (value) => themeProvider.toggleTheme(value),
            trackColor: MaterialStateProperty.resolveWith<Color>((states) {
              final brightness = Theme.of(context).brightness;
              if (brightness == Brightness.light) {
                return Colors.white;
              }
              return Theme.of(context)
                      .switchTheme
                      .trackColor
                      ?.resolve(states) ??
                  Colors.grey;
            }),
            materialTapTargetSize: MaterialTapTargetSize.padded,
          ),
        ),
      ],
    );
  }
}
