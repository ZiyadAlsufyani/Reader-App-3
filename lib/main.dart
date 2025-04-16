import 'package:flutter/material.dart';
import 'package:reader_app/screens/BookDetailsScreen%20.dart';
import 'package:reader_app/screens/MainScreen.dart';
import 'package:reader_app/screens/onboarding_screen.dart';
import 'package:reader_app/screens/profilePage.dart';
import './screens/main_menu_screen.dart';
import './core/theme/theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ملخصات الكتب',
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      home: const MainMenuPage1(),
      // home: const BookDetailScreen(),
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child!,
        );
      },
    );
  }
}
