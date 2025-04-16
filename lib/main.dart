import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reader_app/providers/user_provider.dart';
import 'package:reader_app/screens/onboarding_screen.dart';
import './screens/main_menu_screen.dart';
import './core/theme/theme.dart';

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
    return MaterialApp(
      title: 'ملخصات الكتب',
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      home: const OnboardingScreen(),
      // home: const MainMenuPage(),
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child!,
        );
      },
    );
  }
}
