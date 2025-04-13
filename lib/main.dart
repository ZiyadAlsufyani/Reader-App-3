import 'package:flutter/material.dart';
import 'package:reader_app/screens/onboarding_screen.dart';
import 'package:reader_app/widgets/auth/login_form.dart';
import './screens/main_menu_screen.dart';
import './screens/login_screen.dart';
import './core/theme/theme.dart';
import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:amplify_auth_cognito/amplify_auth_cognito.dart';
import 'amplifyconfiguration.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await _configureAmplify();
  runApp(const MyApp());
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
      home: const OnboardingScreen(),
      // home: const LoginScreen(),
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
