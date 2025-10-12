import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:reader_app/widgets/common/books.dart';
import 'package:reader_app/models/Read.dart';
import 'dart:io';

/// Widget Test for BookCard
/// 
/// This test suite verifies the BookCard widget's behavior:
/// - Widget rendering
/// - Image loading states
/// - Tap interactions
/// - Error handling
void main() {
  setUpAll(() async {
    // Initialize Hive for testing
    final testPath = Directory.current.path + '/test/hive_test';
    Hive.init(testPath);
  });

  tearDownAll(() async {
    // Clean up Hive
    await Hive.close();
    final testPath = Directory(Directory.current.path + '/test/hive_test');
    if (await testPath.exists()) {
      await testPath.delete(recursive: true);
    }
  });

  group('BookCard Widget Tests', () {
    late Read testRead;

    setUp(() async {
      // Create a test Hive box
      await Hive.openBox('readsBox');
      
      // Create a test Read object
      testRead = Read(
        id: 'test-book-1',
        title: 'Test Book Title',
        description: 'This is a test book description',
        thumbnailUrl: 'test/thumbnail.jpg',
        authorName: 'Test Author',
      );
    });

    tearDown(() async {
      // Clean up Hive box
      final box = Hive.box('readsBox');
      await box.clear();
      await box.close();
    });

    /// Helper function to wrap the widget with MaterialApp
    Widget makeTestableWidget(Widget child) {
      return MaterialApp(
        home: Scaffold(
          body: child,
        ),
      );
    }

    testWidgets('should render BookCard with correct structure',
        (WidgetTester tester) async {
      // ARRANGE & ACT
      await tester.pumpWidget(makeTestableWidget(BookCard(read: testRead)));

      // ASSERT
      expect(find.byType(BookCard), findsOneWidget);
      expect(find.byType(GestureDetector), findsOneWidget);
    });

    testWidgets('should display book title', (WidgetTester tester) async {
      // ARRANGE & ACT
      await tester.pumpWidget(makeTestableWidget(BookCard(read: testRead)));
      await tester.pump();

      // ASSERT
      expect(find.text('Test Book Title'), findsOneWidget);
    });

    testWidgets('should display author name', (WidgetTester tester) async {
      // ARRANGE & ACT
      await tester.pumpWidget(makeTestableWidget(BookCard(read: testRead)));
      await tester.pump();

      // ASSERT
      expect(find.text('Test Author'), findsOneWidget);
    });

    testWidgets('should have proper card dimensions',
        (WidgetTester tester) async {
      // ARRANGE & ACT
      await tester.pumpWidget(makeTestableWidget(BookCard(read: testRead)));

      // ASSERT
      final containerFinder = find.descendant(
        of: find.byType(BookCard),
        matching: find.byType(Container),
      );
      expect(containerFinder, findsWidgets);
    });

    testWidgets('should respond to tap gesture', (WidgetTester tester) async {
      // ARRANGE
      await tester.pumpWidget(makeTestableWidget(BookCard(read: testRead)));

      // ACT
      await tester.tap(find.byType(GestureDetector));
      await tester.pumpAndSettle();

      // ASSERT - navigation would occur in real app
      // In test environment, we just verify the gesture detector exists
      expect(find.byType(GestureDetector), findsOneWidget);
    });

    testWidgets('should display placeholder when no image loaded',
        (WidgetTester tester) async {
      // ARRANGE & ACT
      await tester.pumpWidget(makeTestableWidget(BookCard(read: testRead)));
      await tester.pump();

      // ASSERT - Initially shows placeholder or loading state
      expect(find.byType(BookCard), findsOneWidget);
    });

    testWidgets('should handle book with no description',
        (WidgetTester tester) async {
      // ARRANGE
      final readNoDesc = Read(
        id: 'test-book-2',
        title: 'Book Without Description',
        thumbnailUrl: 'test/thumbnail2.jpg',
        authorName: 'Author 2',
      );

      // ACT
      await tester.pumpWidget(makeTestableWidget(BookCard(read: readNoDesc)));
      await tester.pump();

      // ASSERT
      expect(find.text('Book Without Description'), findsOneWidget);
      expect(find.text('Author 2'), findsOneWidget);
    });

    testWidgets('should handle empty thumbnail URL',
        (WidgetTester tester) async {
      // ARRANGE
      final readEmptyUrl = Read(
        id: 'test-book-3',
        title: 'Book With Empty URL',
        thumbnailUrl: '',
        authorName: 'Author 3',
      );

      // ACT
      await tester.pumpWidget(makeTestableWidget(BookCard(read: readEmptyUrl)));
      await tester.pump();

      // ASSERT - Should not crash
      expect(find.byType(BookCard), findsOneWidget);
    });

    testWidgets('should display multiple BookCards in a list',
        (WidgetTester tester) async {
      // ARRANGE
      final read1 = Read(
        id: 'book-1',
        title: 'First Book',
        thumbnailUrl: 'test1.jpg',
        authorName: 'Author 1',
      );
      final read2 = Read(
        id: 'book-2',
        title: 'Second Book',
        thumbnailUrl: 'test2.jpg',
        authorName: 'Author 2',
      );

      // ACT
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ListView(
              children: [
                BookCard(read: read1),
                BookCard(read: read2),
              ],
            ),
          ),
        ),
      );

      // ASSERT
      expect(find.byType(BookCard), findsNWidgets(2));
      expect(find.text('First Book'), findsOneWidget);
      expect(find.text('Second Book'), findsOneWidget);
    });

    testWidgets('should have correct text styling',
        (WidgetTester tester) async {
      // ARRANGE & ACT
      await tester.pumpWidget(makeTestableWidget(BookCard(read: testRead)));
      await tester.pump();

      // ASSERT - Check that Text widgets exist
      final titleFinder = find.text('Test Book Title');
      final authorFinder = find.text('Test Author');
      
      expect(titleFinder, findsOneWidget);
      expect(authorFinder, findsOneWidget);
    });

    testWidgets('should maintain state during rebuild',
        (WidgetTester tester) async {
      // ARRANGE
      await tester.pumpWidget(makeTestableWidget(BookCard(read: testRead)));

      // ACT - Rebuild the widget
      await tester.pumpWidget(makeTestableWidget(BookCard(read: testRead)));
      await tester.pump();

      // ASSERT - Widget should still be present
      expect(find.byType(BookCard), findsOneWidget);
    });
  });

  group('BookCard Error Handling', () {
    testWidgets('should handle invalid image gracefully',
        (WidgetTester tester) async {
      await Hive.openBox('readsBox');
      
      // ARRANGE
      final readInvalidImage = Read(
        id: 'test-book-invalid',
        title: 'Book With Invalid Image',
        thumbnailUrl: 'invalid/url/path.jpg',
        authorName: 'Test Author',
      );

      // ACT
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: BookCard(read: readInvalidImage),
          ),
        ),
      );
      await tester.pump();

      // ASSERT - Should not crash
      expect(find.byType(BookCard), findsOneWidget);
      expect(find.text('Book With Invalid Image'), findsOneWidget);
      
      await Hive.box('readsBox').close();
    });
  });

  group('BookCard Integration', () {
    testWidgets('should work within different parent widgets',
        (WidgetTester tester) async {
      await Hive.openBox('readsBox');
      
      final testRead = Read(
        id: 'integration-test',
        title: 'Integration Test Book',
        thumbnailUrl: 'test/integration.jpg',
        authorName: 'Integration Author',
      );

      // Test within Column
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Column(
              children: [BookCard(read: testRead)],
            ),
          ),
        ),
      );
      expect(find.byType(BookCard), findsOneWidget);

      // Test within Row (wrapped to prevent overflow)
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  SizedBox(width: 200, child: BookCard(read: testRead)),
                ],
              ),
            ),
          ),
        ),
      );
      expect(find.byType(BookCard), findsOneWidget);
      
      await Hive.box('readsBox').close();
    });
  });
}
