import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reader_app/core/theme/theme.dart';
import 'package:reader_app/providers/bookProvider.dart';
import 'package:reader_app/screens/BookDetailsScreen%20.dart';
import 'package:reader_app/screens/MainScreen.dart';
import 'package:provider/provider.dart';
import 'package:reader_app/providers/user_provider.dart';
import 'package:reader_app/screens/onboarding_screen.dart';
import 'package:reader_app/screens/profilePage.dart';
import './screens/main_menu_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => UserProvider(
            userId: '123',
            email: 'temp@example.com',
            password: "abc123",
            name: 'Test User',
            profilePictureUrl: '',
            createdAt: DateTime.now(),
            lastLogin: DateTime.now(),
          ),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => BookProvider()),
      ],
      child: MaterialApp(
        title: 'ملخصات الكتب',
        debugShowCheckedModeBanner: false,
        theme: appTheme,
        home: const MainMenuPage1(),
        builder: (context, child) {
          return Directionality(
            textDirection: TextDirection.rtl,
            child: child!,
          );
        },
        onGenerateRoute: (settings) {
          if (settings.name == '/book-details') {
            return MaterialPageRoute(
              builder: (_) => const BookDetailScreen(),
            );
          }
          return null;
        },
      ),
    );
  }
}
