import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reader_app/core/theme.dart';
import 'package:reader_app/providers/book_progress_provider.dart';
import 'package:reader_app/providers/read_provider.dart';
import 'package:reader_app/providers/theme_provider.dart';
import 'package:reader_app/screens/book_details_screen.dart';
import 'package:reader_app/screens/main_screen.dart';
import 'package:reader_app/providers/user_provider.dart';
import 'package:reader_app/screens/onboarding_screen.dart';
import 'package:reader_app/widgets/onboarding/onboarding_page.dart';
import './screens/login_screen.dart';
import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:amplify_auth_cognito/amplify_auth_cognito.dart';
import 'package:amplify_api/amplify_api.dart';
import 'package:amplify_storage_s3/amplify_storage_s3.dart';
import 'package:amplify_analytics_pinpoint/amplify_analytics_pinpoint.dart';
import 'models/ModelProvider.dart';
import 'amplifyconfiguration.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await _configureAmplify();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ReadProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
        ChangeNotifierProvider(create: (_) => BookProgressProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

Future<void> _configureAmplify() async {
  try {
    if (!Amplify.isConfigured) {
      // Initialize plugins
      final auth = AmplifyAuthCognito();
      final api = AmplifyAPI(
        options: APIPluginOptions(modelProvider: ModelProvider.instance),
      );
      final storage = AmplifyStorageS3();
      final analyticsPlugin = AmplifyAnalyticsPinpoint();
      // Add plugins
      await Amplify.addPlugins([
        auth,
        api,
        storage,
        analyticsPlugin,
      ]);

      // Configure Amplify
      await Amplify.configure(amplifyconfig);
      safePrint('Successfully configured Amplify');
    }
  } catch (e) {
    safePrint('Error configuring Amplify: $e');
  }
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isLoading = true;
  bool _isSignedIn = false;

  @override
  void initState() {
    super.initState();
    _checkAuthStatus();
  }

  Future<void> _checkAuthStatus() async {
    try {
      final session = await Amplify.Auth.fetchAuthSession();
      final signedIn = session.isSignedIn;

      if (mounted) {
        setState(() {
          _isSignedIn = signedIn;
        });
      }

      if (signedIn && mounted) {
        // Load user data once, immediately after sign-in is confirmed
        await Provider.of<UserProvider>(context, listen: false).loadUser();
      }
    } catch (e) {
      safePrint('Error checking auth status: $e');
      if (mounted) {
        setState(() {
          _isSignedIn = false;
        });
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return MaterialApp(
      title: 'ملخصات الكتب',
      debugShowCheckedModeBanner: false,
      themeMode: themeProvider.themeMode,
      theme: lightTheme,
      darkTheme: darkTheme,
      home: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _isSignedIn
              ? const MainScreen()
              : const OnboardingScreen(),
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child!,
        );
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/book-details') {
          final book = settings.arguments as Read;
          return MaterialPageRoute(
            builder: (_) => BookDetailsScreen(read: book),
          );
        }
        return null;
      },
    );
  }
}
