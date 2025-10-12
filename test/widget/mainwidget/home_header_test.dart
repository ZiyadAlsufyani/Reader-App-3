import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:reader_app/widgets/mainwidget/home_header.dart';
import 'package:reader_app/providers/user_provider.dart';
import 'package:reader_app/providers/theme_provider.dart';
import 'package:reader_app/models/User.dart';

// Simple mock classes with manual override
class MockUserProvider extends ChangeNotifier implements UserProvider {
  User? _user;
  
  MockUserProvider({User? user}) : _user = user;
  
  @override
  User? get user => _user;
  
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class MockThemeProvider extends ChangeNotifier implements ThemeProvider {
  String _themeImage = 'assets/illustrations/pinkocean.png';
  
  @override
  String get themeImage => _themeImage;
  
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Widget Test for HomeHeader
/// 
/// Tests the home header widget displaying user greeting and streak
void main() {
  group('HomeHeader Widget Tests', () {
    late MockUserProvider mockUserProvider;
    late MockThemeProvider mockThemeProvider;

    setUp(() {
      mockUserProvider = MockUserProvider(user: null);
      mockThemeProvider = MockThemeProvider();
    });

    Widget makeTestableWidget(Widget child) {
      return MultiProvider(
        providers: [
          ChangeNotifierProvider<UserProvider>.value(value: mockUserProvider),
          ChangeNotifierProvider<ThemeProvider>.value(value: mockThemeProvider),
        ],
        child: MaterialApp(
          home: Scaffold(
            body: child,
          ),
        ),
      );
    }

    testWidgets('should render header container', (WidgetTester tester) async {
      // ACT
      await tester.pumpWidget(makeTestableWidget(const HomeHeader()));

      // ASSERT
      expect(find.byType(Container), findsWidgets);
    });

    testWidgets('should display default name when user is null',
        (WidgetTester tester) async {
      // ACT
      await tester.pumpWidget(makeTestableWidget(const HomeHeader()));

      // ASSERT
      expect(find.text('أهلاً بعودتك يا زائر,'), findsOneWidget);
    });

    testWidgets('should display Stack widget', (WidgetTester tester) async {
      // ACT
      await tester.pumpWidget(makeTestableWidget(const HomeHeader()));

      // ASSERT
      expect(find.byType(Stack), findsOneWidget);
    });

    testWidgets('should have Image.asset for background',
        (WidgetTester tester) async {
      // ACT
      await tester.pumpWidget(makeTestableWidget(const HomeHeader()));

      // ASSERT
      expect(find.byType(Image), findsOneWidget);
    });

    testWidgets('should have proper padding', (WidgetTester tester) async {
      // ACT
      await tester.pumpWidget(makeTestableWidget(const HomeHeader()));

      // ASSERT
      expect(find.byType(Padding), findsWidgets);
    });

    testWidgets('should display default streak message when user is null',
        (WidgetTester tester) async {
      // ACT
      await tester.pumpWidget(makeTestableWidget(const HomeHeader()));

      // ASSERT
      expect(find.text('عد غداً لتبدأ سلسلة القراءة المتواصلة'), findsOneWidget);
    });

    testWidgets('should have Column for content layout',
        (WidgetTester tester) async {
      // ACT
      await tester.pumpWidget(makeTestableWidget(const HomeHeader()));

      // ASSERT
      expect(find.byType(Column), findsOneWidget);
    });

    testWidgets('should have SizedBox for spacing', (WidgetTester tester) async {
      // ACT
      await tester.pumpWidget(makeTestableWidget(const HomeHeader()));

      // ASSERT
      expect(find.byType(SizedBox), findsWidgets);
    });

    testWidgets('should be positioned at top with Align',
        (WidgetTester tester) async {
      // ACT
      await tester.pumpWidget(makeTestableWidget(const HomeHeader()));

      // ASSERT
      expect(find.byType(Align), findsOneWidget);
    });
  });
}
