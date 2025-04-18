import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reader_app/core/theme/theme.dart';
import 'package:reader_app/providers/book_provider.dart';
import 'package:reader_app/screens/book_details_screen.dart';
import 'package:reader_app/screens/main_screen.dart';
import 'package:reader_app/providers/user_provider.dart';
import 'package:reader_app/screens/onboarding_screen.dart';
import 'package:reader_app/screens/profile_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => BookProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ملخصات الكتب',
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      // home: const MainScreen(),
      home: const OnboardingScreen(),
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child!,
        );
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/book-details') {
          return MaterialPageRoute(
            builder: (_) => const BookDetailsScreen(),
          );
        }
        return null;
      },
    );
  }
}
