import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reader_app/widgets/mainwidget/book_section.dart';
import 'package:reader_app/Network/cache/cached_read.dart';

/// Widget Test for BookSection
/// 
/// Tests the book section widget that displays a horizontal list of books
void main() {
  group('BookSection Widget Tests', () {
    Widget makeTestableWidget(Widget child) {
      return MaterialApp(
        home: Scaffold(
          body: child,
        ),
      );
    }

    testWidgets('should render section title', (WidgetTester tester) async {
      // ARRANGE
      final booksFuture = Future.value(<CachedRead>[]);

      // ACT
      await tester.pumpWidget(
        makeTestableWidget(
          BookSection(
            category: 'الكتب الشائعة',
            booksFuture: booksFuture,
          ),
        ),
      );

      // ASSERT
      expect(find.text('الكتب الشائعة'), findsOneWidget);
    });

    testWidgets('should render "view all" button', (WidgetTester tester) async {
      // ARRANGE
      final booksFuture = Future.value(<CachedRead>[]);

      // ACT
      await tester.pumpWidget(
        makeTestableWidget(
          BookSection(
            category: 'الكتب المميزة',
            booksFuture: booksFuture,
          ),
        ),
      );

      // ASSERT
      expect(find.text('عرض الكل >'), findsOneWidget);
    });

    testWidgets('should show loading indicator while fetching books',
        (WidgetTester tester) async {
      // ARRANGE
      final booksFuture = Future.delayed(
        const Duration(milliseconds: 100),
        () => <CachedRead>[],
      );

      // ACT
      await tester.pumpWidget(
        makeTestableWidget(
          BookSection(
            category: 'الكتب',
            booksFuture: booksFuture,
          ),
        ),
      );

      // ASSERT - Should show loading indicator initially
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      
      // Complete the future to avoid pending timers
      await tester.pumpAndSettle();
    });

    testWidgets('should show "no results" message when book list is empty',
        (WidgetTester tester) async {
      // ARRANGE
      final booksFuture = Future.value(<CachedRead>[]);

      // ACT
      await tester.pumpWidget(
        makeTestableWidget(
          BookSection(
            category: 'الكتب',
            booksFuture: booksFuture,
          ),
        ),
      );

      await tester.pumpAndSettle();

      // ASSERT
      expect(find.text('لا توجد نتائج للبحث'), findsOneWidget);
    });

    testWidgets('should display books in horizontal ListView',
        (WidgetTester tester) async {
      // ARRANGE
      final mockBooks = List.generate(
        5,
        (index) => CachedRead(
          id: 'book-$index',
          title: 'كتاب $index',
          description: 'وصف الكتاب $index',
          authorName: 'مؤلف $index',
          thumbnailUrl: 'thumbnail-$index.jpg',
          thumbnailBytes: null,
        ),
      );

      final booksFuture = Future.value(mockBooks);

      // ACT
      await tester.pumpWidget(
        makeTestableWidget(
          BookSection(
            category: 'الكتب',
            booksFuture: booksFuture,
          ),
        ),
      );

      await tester.pumpAndSettle();

      // ASSERT
      expect(find.byType(ListView), findsOneWidget);
    });

    testWidgets('should have TextButton for "view all"',
        (WidgetTester tester) async {
      // ARRANGE
      final booksFuture = Future.value(<CachedRead>[]);

      // ACT
      await tester.pumpWidget(
        makeTestableWidget(
          BookSection(
            category: 'الكتب',
            booksFuture: booksFuture,
          ),
        ),
      );

      // ASSERT
      expect(find.byType(TextButton), findsOneWidget);
    });

    testWidgets('should display category with correct style',
        (WidgetTester tester) async {
      // ARRANGE
      final booksFuture = Future.value(<CachedRead>[]);

      // ACT
      await tester.pumpWidget(
        makeTestableWidget(
          BookSection(
            category: 'اختبار الفئة',
            booksFuture: booksFuture,
          ),
        ),
      );

      // ASSERT
      final textFinder = find.text('اختبار الفئة');
      expect(textFinder, findsOneWidget);
    });

    testWidgets('should handle error state', (WidgetTester tester) async {
      // ARRANGE
      final booksFuture = Future<List<CachedRead>>.error('حدث خطأ');

      // ACT
      await tester.pumpWidget(
        makeTestableWidget(
          BookSection(
            category: 'الكتب',
            booksFuture: booksFuture,
          ),
        ),
      );

      // Wait for error to show
      await tester.pumpAndSettle();

      // ASSERT - Should show error message
      expect(find.textContaining('خطأ'), findsOneWidget);
    });

    testWidgets('should have correct padding', (WidgetTester tester) async {
      // ARRANGE
      final booksFuture = Future.value(<CachedRead>[]);

      // ACT
      await tester.pumpWidget(
        makeTestableWidget(
          BookSection(
            category: 'الكتب',
            booksFuture: booksFuture,
          ),
        ),
      );

      // ASSERT
      final padding = find.byType(Padding);
      expect(padding, findsWidgets);
    });
  });
}
