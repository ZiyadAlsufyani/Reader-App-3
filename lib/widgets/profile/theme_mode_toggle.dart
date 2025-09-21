


/// This file has been deprecated and is no longer in use.
/// will be deleted in future updates.



// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:reader_app/providers/theme_provider.dart';

// class ThemeModeToggle extends StatefulWidget {
//   const ThemeModeToggle({super.key});

//   @override
//   State<ThemeModeToggle> createState() => _ThemeModeToggleState();
// }

// class _ThemeModeToggleState extends State<ThemeModeToggle> {
//   @override
//   Widget build(BuildContext context) {
//     final themeProvider = Provider.of<ThemeProvider>(context);
//     bool isDarkMode = themeProvider.themeMode == ThemeMode.dark;

//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text(
//           isDarkMode ? 'الوضع الليلي' : 'الوضع النهاري',
//           selectionColor: Theme.of(context).textTheme.bodyMedium?.color,
//         ),
//         Switch(
//           value: isDarkMode,
//           onChanged: (value) => themeProvider.toggleTheme(value),
//         ),
//       ],
//     );
//   }
// }
