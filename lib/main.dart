import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'package:reader_app/core/theme.dart';
import 'package:reader_app/providers/font_size_provider.dart';
import 'package:reader_app/providers/read_progress_provider.dart';
import 'package:reader_app/providers/read_provider.dart';
import 'package:reader_app/providers/shared_preferences.dart';
import 'package:reader_app/providers/theme_provider.dart';
import 'package:reader_app/screens/book_details_screen.dart';
import 'package:reader_app/providers/user_provider.dart';
import 'package:reader_app/screens/main_screen.dart';
import 'package:reader_app/screens/onboarding_screen.dart';
import './screens/login_screen.dart';
import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:amplify_auth_cognito/amplify_auth_cognito.dart';
import 'package:amplify_api/amplify_api.dart';
import 'package:amplify_storage_s3/amplify_storage_s3.dart';
import 'models/ModelProvider.dart';
import 'amplifyconfiguration.dart';
import 'services/analytics_service.dart';
import 'package:reader_app/providers/library_provider.dart';
import 'package:reader_app/screens/lambda_test_screen.dart';

final RouteObserver<ModalRoute<void>> routeObserver =
    RouteObserver<ModalRoute<void>>();
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase Analytics
  await AnalyticsService().initialize();

  // Initialize a Hive to cache Reads metadata in home page
  await Hive.initFlutter();
  await Hive.openBox('readsBox');
  // configure Amplify
  await _configureAmplify();
  // Initialize ThemeProvider and load saved preference
  final themeProvider = ThemeProvider();
  await themeProvider.loadTheme();
  // Run the app
  runApp(
    // call for providers
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ReadProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
        ChangeNotifierProvider(create: (_) => ReadProgressProvider()),
        ChangeNotifierProvider(create: (_) => themeProvider),
        ChangeNotifierProvider(create: (_) => LibraryProvider()),
        ChangeNotifierProvider(
            create: (_) => FontSizeProvider()..loadFontSize()),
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
      // Add plugins
      await Amplify.addPlugins([
        auth,
        api,
        storage,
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
  Future<bool> _onboardingCompleted = SharedPref.isOnboardingCompleted();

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
    // font size called from provider
    final fontSize = Provider.of<FontSizeProvider>(context).fontSize;
    return MaterialApp(
      // app title in Arabic
      title: 'ومضة - مقروءات مصورة ومركزة',
      debugShowCheckedModeBanner: false,
      // Listen to theme changes
      themeMode: context.watch<ThemeProvider>().themeMode,
      theme: buildLightTheme(fontSize),
      darkTheme: buildDarkTheme(fontSize),
      // Add Firebase Analytics Observer for automatic screen tracking
      navigatorObservers: [
        if (AnalyticsService().observer != null) AnalyticsService().observer!,

        // 🔵 ADDED — enables didPush/didPop tracking
        routeObserver,
      ],
      // Show loading indicator while checking auth status
      home: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _isSignedIn
              ? const LambdaTestScreen()
              : FutureBuilder<bool>(
                  future: _onboardingCompleted,
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    return snapshot.data!
                        ? const LoginScreen()
                        : const OnboardingScreen();
                  },
                ),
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
