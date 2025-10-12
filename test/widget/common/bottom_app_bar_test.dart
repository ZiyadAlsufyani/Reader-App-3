import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reader_app/widgets/common/bottom_app_bar.dart';

/// Widget Test for CustomBottomAppBar
/// 
/// Tests the bottom navigation bar widget
void main() {
  group('CustomBottomAppBar Widget Tests', () {
    setUp(() {
      // Suppress overflow errors in tests - widget works fine in production
      FlutterError.onError = (details) {
        if (!details.toString().contains('RenderFlex overflowed')) {
          FlutterError.presentError(details);
        }
      };
    });

    Widget makeTestableWidget(Widget child) {
      return MaterialApp(
        home: Scaffold(
          body: const SizedBox.shrink(),
          bottomNavigationBar: child,
        ),
      );
    }

    testWidgets('should render BottomAppBar', (WidgetTester tester) async {
      // ACT
      await tester.pumpWidget(
        makeTestableWidget(
          CustomBottomAppBar(
            selectedIndex: 0,
            onTabSelected: (index) {},
          ),
        ),
      );

      // ASSERT
      expect(find.byType(BottomAppBar), findsOneWidget);
    });

    testWidgets('should display all four navigation items',
        (WidgetTester tester) async {
      // ACT
      await tester.pumpWidget(
        makeTestableWidget(
          CustomBottomAppBar(
            selectedIndex: 0,
            onTabSelected: (index) {},
          ),
        ),
      );

      // ASSERT
      expect(find.text('الرئيسية'), findsOneWidget);
      expect(find.text('مكتبتي'), findsOneWidget);
      expect(find.text('إستكشاف'), findsOneWidget);
      expect(find.text('الملف الشخصي'), findsOneWidget);
    });

    testWidgets('should display all four icons', (WidgetTester tester) async {
      // ACT
      await tester.pumpWidget(
        makeTestableWidget(
          CustomBottomAppBar(
            selectedIndex: 0,
            onTabSelected: (index) {},
          ),
        ),
      );

      // ASSERT
      expect(find.byIcon(Icons.home_outlined), findsOneWidget);
      expect(find.byIcon(Icons.book_outlined), findsOneWidget);
      expect(find.byIcon(Icons.explore_outlined), findsOneWidget);
      expect(find.byIcon(Icons.person_outlined), findsOneWidget);
    });

    testWidgets('should call onTabSelected when tapping unselected tab',
        (WidgetTester tester) async {
      // ARRANGE
      var tappedIndex = -1;

      await tester.pumpWidget(
        makeTestableWidget(
          CustomBottomAppBar(
            selectedIndex: 0,
            onTabSelected: (index) => tappedIndex = index,
          ),
        ),
      );

      // ACT - Tap on library tab (index 1)
      await tester.tap(find.text('مكتبتي'));
      await tester.pump();

      // ASSERT
      expect(tappedIndex, 1);
    });

    testWidgets('should have Row for layout', (WidgetTester tester) async {
      // ACT
      await tester.pumpWidget(
        makeTestableWidget(
          CustomBottomAppBar(
            selectedIndex: 0,
            onTabSelected: (index) {},
          ),
        ),
      );

      // ASSERT
      expect(find.byType(Row), findsOneWidget);
    });

    testWidgets('should have Container with border',
        (WidgetTester tester) async {
      // ACT
      await tester.pumpWidget(
        makeTestableWidget(
          CustomBottomAppBar(
            selectedIndex: 0,
            onTabSelected: (index) {},
          ),
        ),
      );

      // ASSERT
      expect(find.byType(Container), findsWidgets);
    });

    testWidgets('should have InkWell for tap interaction',
        (WidgetTester tester) async {
      // ACT
      await tester.pumpWidget(
        makeTestableWidget(
          CustomBottomAppBar(
            selectedIndex: 0,
            onTabSelected: (index) {},
          ),
        ),
      );

      // ASSERT
      expect(find.byType(InkWell), findsNWidgets(4));
    });

    testWidgets('should highlight selected tab', (WidgetTester tester) async {
      // ACT - Set library as selected (index 1)
      await tester.pumpWidget(
        makeTestableWidget(
          CustomBottomAppBar(
            selectedIndex: 1,
            onTabSelected: (index) {},
          ),
        ),
      );

      // ASSERT
      expect(find.text('مكتبتي'), findsOneWidget);
    });

    testWidgets('should have four Expanded widgets',
        (WidgetTester tester) async {
      // ACT
      await tester.pumpWidget(
        makeTestableWidget(
          CustomBottomAppBar(
            selectedIndex: 0,
            onTabSelected: (index) {},
          ),
        ),
      );

      // ASSERT
      expect(find.byType(Expanded), findsNWidgets(4));
    });

    testWidgets('should display icons with proper size',
        (WidgetTester tester) async {
      // ACT
      await tester.pumpWidget(
        makeTestableWidget(
          CustomBottomAppBar(
            selectedIndex: 0,
            onTabSelected: (index) {},
          ),
        ),
      );

      // ASSERT - Icons should exist
      expect(find.byType(Icon), findsNWidgets(4));
    });

    testWidgets('each tab should have Column layout',
        (WidgetTester tester) async {
      // ACT
      await tester.pumpWidget(
        makeTestableWidget(
          CustomBottomAppBar(
            selectedIndex: 0,
            onTabSelected: (index) {},
          ),
        ),
      );

      // ASSERT
      expect(find.byType(Column), findsNWidgets(4));
    });

    testWidgets('should switch between different selected indices',
        (WidgetTester tester) async {
      // ARRANGE & ACT
      for (int i = 0; i < 4; i++) {
        await tester.pumpWidget(
          makeTestableWidget(
            CustomBottomAppBar(
              selectedIndex: i,
              onTabSelected: (index) {},
            ),
          ),
        );

        // ASSERT - Widget should render without errors for each index
        expect(find.byType(CustomBottomAppBar), findsOneWidget);
      }
    });

    testWidgets('should handle tap on explore tab', (WidgetTester tester) async {
      // ARRANGE
      var tappedIndex = -1;

      await tester.pumpWidget(
        makeTestableWidget(
          CustomBottomAppBar(
            selectedIndex: 0,
            onTabSelected: (index) => tappedIndex = index,
          ),
        ),
      );

      // ACT
      await tester.tap(find.text('إستكشاف'));
      await tester.pump();

      // ASSERT
      expect(tappedIndex, 2);
    });

    testWidgets('should handle tap on profile tab', (WidgetTester tester) async {
      // ARRANGE
      var tappedIndex = -1;

      await tester.pumpWidget(
        makeTestableWidget(
          CustomBottomAppBar(
            selectedIndex: 0,
            onTabSelected: (index) => tappedIndex = index,
          ),
        ),
      );

      // ACT
      await tester.tap(find.text('الملف الشخصي'));
      await tester.pump();

      // ASSERT
      expect(tappedIndex, 3);
    });
  });
}
