// import 'package:flutter/material.dart';
// import 'package:flutter_test/flutter_test.dart';
// import 'package:reader_app/widgets/profile/stats/favorite_genres_card.dart';

// /// Widget Test for FavoriteGenresCard
// /// 
// /// This test suite verifies the FavoriteGenresCard widget's display and behavior.
// /// It tests:
// /// - Widget rendering with mock genre data
// /// - Display of genre names and counts
// /// - Display of progress indicators
// /// - Proper layout and styling
// /// - Handling of multiple genres
// void main() {
//   group('FavoriteGenresCard Widget Tests', () {
//     /// Helper function to create test genre data
//     List<GenreData> createMockGenres() {
//       return const [
//         GenreData(name: 'الأدب', count: 45, progress: 0.95),
//         GenreData(name: 'الغموض', count: 28, progress: 0.65),
//         GenreData(name: 'الرومانسية', count: 21, progress: 0.55),
//       ];
//     }

//     /// Helper function to wrap the widget with MaterialApp for testing
//     Widget makeTestableWidget(Widget child) {
//       return MaterialApp(
//         home: Scaffold(
//           body: child,
//         ),
//       );
//     }

//     testWidgets('should render the card with title',
//         (WidgetTester tester) async {
//       // ARRANGE: Create mock data
//       final genres = createMockGenres();

//       // ACT: Build the widget with mock data
//       await tester.pumpWidget(
//         makeTestableWidget(FavoriteGenresCard(genres: genres)),
//       );

//       // ASSERT: Verify the title is displayed
//       expect(find.text('الأنواع المفضلة'), findsOneWidget);
//     });

//     testWidgets('should display all genre names', (WidgetTester tester) async {
//       // ARRANGE: Create mock data
//       final genres = createMockGenres();

//       // ACT: Build the widget with mock data
//       await tester.pumpWidget(
//         makeTestableWidget(FavoriteGenresCard(genres: genres)),
//       );

//       // ASSERT: Verify all genre names are displayed
//       expect(find.text('الأدب'), findsOneWidget);
//       expect(find.text('الغموض'), findsOneWidget);
//       expect(find.text('الرومانسية'), findsOneWidget);
//     });

//     testWidgets('should display all genre counts', (WidgetTester tester) async {
//       // ARRANGE: Create mock data
//       final genres = createMockGenres();

//       // ACT: Build the widget with mock data
//       await tester.pumpWidget(
//         makeTestableWidget(FavoriteGenresCard(genres: genres)),
//       );

//       // ASSERT: Verify all genre counts are displayed
//       expect(find.text('45'), findsOneWidget);
//       expect(find.text('28'), findsOneWidget);
//       expect(find.text('21'), findsOneWidget);
//     });

//     testWidgets('should display progress indicators for each genre',
//         (WidgetTester tester) async {
//       // ARRANGE: Create mock data with 3 genres
//       final genres = createMockGenres();

//       // ACT: Build the widget with mock data
//       await tester.pumpWidget(
//         makeTestableWidget(FavoriteGenresCard(genres: genres)),
//       );

//       // ASSERT: Verify that there are 3 LinearProgressIndicator widgets
//       // (one for each genre)
//       expect(find.byType(LinearProgressIndicator), findsNWidgets(3));
//     });

//     testWidgets('should render Card widget', (WidgetTester tester) async {
//       // ARRANGE: Create mock data
//       final genres = createMockGenres();

//       // ACT: Build the widget
//       await tester.pumpWidget(
//         makeTestableWidget(FavoriteGenresCard(genres: genres)),
//       );

//       // ASSERT: Verify Card widget exists
//       expect(find.byType(Card), findsOneWidget);
//     });

//     testWidgets('should display empty list when no genres provided',
//         (WidgetTester tester) async {
//       // ARRANGE: Create empty genre list
//       final genres = <GenreData>[];

//       // ACT: Build the widget with empty data
//       await tester.pumpWidget(
//         makeTestableWidget(FavoriteGenresCard(genres: genres)),
//       );

//       // ASSERT: Verify title still appears but no genre rows
//       expect(find.text('الأنواع المفضلة'), findsOneWidget);
//       expect(find.byType(LinearProgressIndicator), findsNothing);
//     });

//     testWidgets('should handle single genre', (WidgetTester tester) async {
//       // ARRANGE: Create single genre
//       final genres = const [
//         GenreData(name: 'الخيال العلمي', count: 10, progress: 0.5),
//       ];

//       // ACT: Build the widget with single genre
//       await tester.pumpWidget(
//         makeTestableWidget(FavoriteGenresCard(genres: genres)),
//       );

//       // ASSERT: Verify single genre is displayed correctly
//       expect(find.text('الخيال العلمي'), findsOneWidget);
//       expect(find.text('10'), findsOneWidget);
//       expect(find.byType(LinearProgressIndicator), findsOneWidget);
//     });

//     testWidgets('should display many genres', (WidgetTester tester) async {
//       // ARRANGE: Create many genres using the default factory
//       final genres = defaultGenres();

//       // ACT: Build the widget with many genres
//       await tester.pumpWidget(
//         makeTestableWidget(FavoriteGenresCard(genres: genres)),
//       );

//       // ASSERT: Verify all genres are displayed
//       expect(find.text('الأدب'), findsOneWidget);
//       expect(find.text('الغموض'), findsOneWidget);
//       expect(find.text('الرومانسية'), findsOneWidget);
//       expect(find.text('الخيال العلمي'), findsOneWidget);
//       expect(find.text('السيرة الذاتية'), findsOneWidget);
//       expect(find.text('أخرى'), findsOneWidget);

//       // Verify correct number of progress indicators
//       expect(find.byType(LinearProgressIndicator), findsNWidgets(6));
//     });

//     testWidgets('should display genre with zero count',
//         (WidgetTester tester) async {
//       // ARRANGE: Create genre with zero count
//       final genres = const [
//         GenreData(name: 'تاريخ', count: 0, progress: 0.0),
//       ];

//       // ACT: Build the widget
//       await tester.pumpWidget(
//         makeTestableWidget(FavoriteGenresCard(genres: genres)),
//       );

//       // ASSERT: Verify zero count is displayed
//       expect(find.text('تاريخ'), findsOneWidget);
//       expect(find.text('0'), findsOneWidget);
//     });

//     testWidgets('should have proper widget hierarchy',
//         (WidgetTester tester) async {
//       // ARRANGE: Create mock data
//       final genres = createMockGenres();

//       // ACT: Build the widget
//       await tester.pumpWidget(
//         makeTestableWidget(FavoriteGenresCard(genres: genres)),
//       );

//       // ASSERT: Verify the widget structure
//       // Card should contain Padding
//       final cardFinder = find.byType(Card);
//       expect(cardFinder, findsOneWidget);

//       // Find Padding inside Card
//       final paddingInCard = find.descendant(
//         of: cardFinder,
//         matching: find.byType(Padding),
//       );
//       expect(paddingInCard, findsWidgets);

//       // Find Column inside the structure
//       final columnFinder = find.descendant(
//         of: cardFinder,
//         matching: find.byType(Column),
//       );
//       expect(columnFinder, findsOneWidget);
//     });

//     testWidgets('progress indicators should be in ClipRRect',
//         (WidgetTester tester) async {
//       // ARRANGE: Create mock data
//       final genres = createMockGenres();

//       // ACT: Build the widget
//       await tester.pumpWidget(
//         makeTestableWidget(FavoriteGenresCard(genres: genres)),
//       );

//       // ASSERT: Verify ClipRRect widgets exist (for rounded progress bars)
//       expect(find.byType(ClipRRect), findsWidgets);
//     });

//     testWidgets('each genre row should contain Row widget',
//         (WidgetTester tester) async {
//       // ARRANGE: Create mock data with 3 genres
//       final genres = createMockGenres();

//       // ACT: Build the widget
//       await tester.pumpWidget(
//         makeTestableWidget(FavoriteGenresCard(genres: genres)),
//       );

//       // ASSERT: Verify Row widgets exist (one for each genre)
//       // There should be multiple Row widgets in the layout
//       expect(find.byType(Row), findsWidgets);
//     });
//   });

//   group('GenreData Model Tests', () {
//     test('should create GenreData instance', () {
//       // ACT: Create a GenreData instance
//       const genre = GenreData(
//         name: 'Test Genre',
//         count: 42,
//         progress: 0.75,
//       );

//       // ASSERT: Verify properties
//       expect(genre.name, 'Test Genre');
//       expect(genre.count, 42);
//       expect(genre.progress, 0.75);
//     });

//     test('defaultGenres should return correct number of genres', () {
//       // ACT: Get default genres
//       final genres = defaultGenres();

//       // ASSERT: Verify we get 6 default genres
//       expect(genres.length, 6);
//     });

//     test('defaultGenres should have correct data', () {
//       // ACT: Get default genres
//       final genres = defaultGenres();

//       // ASSERT: Verify first genre
//       expect(genres[0].name, 'الأدب');
//       expect(genres[0].count, 45);
//       expect(genres[0].progress, 0.95);
//     });
//   });
// }
