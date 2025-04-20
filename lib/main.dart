import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reader_app/core/theme/theme.dart';
import 'package:reader_app/providers/book_provider.dart';
import 'package:reader_app/screens/book_details_screen.dart';
import 'package:reader_app/screens/main_screen.dart';
import 'package:reader_app/providers/user_provider.dart';
import 'package:reader_app/screens/onboarding_screen.dart';
import 'package:reader_app/widgets/auth/login_form.dart';
import 'package:reader_app/screens/profile_screen.dart';
import './screens/login_screen.dart';
import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:amplify_auth_cognito/amplify_auth_cognito.dart';
import 'amplifyconfiguration.dart';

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

Future<void> _configureAmplify() async {
  try {
    final auth = AmplifyAuthCognito();
    await Amplify.addPlugin(auth);
    await Amplify.configure(amplifyconfig);
    print('Successfully configured Amplify');
  } catch (e) {
    print('Error configuring Amplify: $e');
  }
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
      //home: const OnboardingScreen(),
      home: const LoginScreen(),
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
