# Widget Tests for Reader App

This directory contains comprehensive widget tests for the Reader App's UI components.

## Directory Structure

```
test/widget/
├── auth/
│   ├── login_form_test.dart
│   └── signup_form_test.dart
├── mainwidget/
│   └── continue_reading_card_test.dart
└── profile/
    └── favorite_genres_card_test.dart
```

## Test Files Overview

### 1. login_form_test.dart
Tests the login form widget (`lib/widgets/auth/login_form.dart`).

**What it tests:**
- ✅ All UI elements are rendered (email field, password field, buttons)
- ✅ Text input functionality for email and password fields
- ✅ Password field obscures text
- ✅ Form validation triggers on submit
- ✅ Forgot password button is present
- ✅ Sign-up redirect link works
- ✅ Email field uses email keyboard type

**Key test concepts demonstrated:**
- Finding widgets by type and text
- Simulating user input with `enterText()`
- Verifying widget properties
- Testing form structure

### 2. signup_form_test.dart
Tests the sign-up form widget (`lib/widgets/auth/signup_form.dart`).

**What it tests:**
- ✅ All form fields are rendered (name, email, password, confirm password)
- ✅ Text input functionality for all fields
- ✅ Checkbox for terms and conditions
- ✅ Checkbox state changes when tapped
- ✅ Sign-up button is disabled when checkbox is unchecked
- ✅ Sign-up button is enabled when checkbox is checked
- ✅ Form validation structure
- ✅ Complete form submission flow

**Key test concepts demonstrated:**
- Testing stateful widgets
- Checkbox interaction
- Button state management
- Multiple field validation

### 3. continue_reading_card_test.dart
Tests the continue reading card widget (`lib/widgets/mainwidget/continue_reading_card.dart`).

**What it tests:**
- ✅ Widget renders in loading state
- ✅ Widget handles missing data gracefully
- ✅ Container structure is correct
- ✅ Documentation for testing with mocked API data

**Key test concepts demonstrated:**
- Testing async data loading
- Working with Provider pattern
- Handling different widget states
- Documentation of integration testing approach

**Note:** This widget requires API mocking for complete testing. See the test file comments for implementation guidance.

### 4. favorite_genres_card_test.dart
Tests the favorite genres card widget (`lib/widgets/profile/stats/favorite_genres_card.dart`).

**What it tests:**
- ✅ Card renders with title
- ✅ All genre names are displayed
- ✅ All genre counts are displayed
- ✅ Progress indicators for each genre
- ✅ Handles empty genre list
- ✅ Handles single genre
- ✅ Handles multiple genres
- ✅ Widget hierarchy is correct
- ✅ GenreData model works correctly

**Key test concepts demonstrated:**
- Testing with mock data
- List rendering
- Progress indicator verification
- Model/data class testing

## Running the Tests

### Run All Widget Tests
```powershell
flutter test test/widget/
```

### Run Specific Test File
```powershell
# Login form tests
flutter test test/widget/auth/login_form_test.dart

# Signup form tests
flutter test test/widget/auth/signup_form_test.dart

# Continue reading card tests
flutter test test/widget/mainwidget/continue_reading_card_test.dart

# Favorite genres card tests
flutter test test/widget/profile/favorite_genres_card_test.dart
```

### Run Tests with Coverage
```powershell
flutter test --coverage test/widget/
```

### Run Tests in Watch Mode (auto-rerun on changes)
```powershell
flutter test --watch test/widget/
```

## Understanding Widget Test Components

### 1. `testWidgets()` Function
Defines a widget test. Takes a description and a callback with a `WidgetTester` parameter.

```dart
testWidgets('should render button', (WidgetTester tester) async {
  // Test code here
});
```

### 2. `tester.pumpWidget()`
Builds and renders a widget for testing.

```dart
await tester.pumpWidget(MyWidget());
```

### 3. `find` API
Locates widgets in the widget tree.

```dart
find.text('Login')           // Find by text
find.byType(ElevatedButton)  // Find by widget type
find.byKey(Key('my-key'))    // Find by key
```

### 4. `expect()` Assertions
Verifies test conditions.

```dart
expect(find.text('Hello'), findsOneWidget);
expect(find.byType(Button), findsNWidgets(2));
expect(find.text('Missing'), findsNothing);
```

### 5. `tester.pump()` and `tester.pumpAndSettle()`
- `pump()`: Triggers a single frame rebuild
- `pumpAndSettle()`: Waits for all animations/async operations to complete

```dart
await tester.pump();           // One frame
await tester.pumpAndSettle();  // Wait until settled
```

### 6. User Interactions
```dart
await tester.enterText(finder, 'text');  // Enter text
await tester.tap(finder);                // Tap widget
await tester.drag(finder, offset);       // Drag gesture
await tester.longPress(finder);          // Long press
```

## Common Testing Patterns

### Wrapping Widgets for Testing
Many widgets need context, theme, or providers:

```dart
Widget makeTestableWidget(Widget child) {
  return MaterialApp(
    home: Scaffold(
      body: child,
    ),
  );
}
```

### Testing with Provider
```dart
Widget makeTestableWidget(Widget child) {
  return MultiProvider(
    providers: [
      ChangeNotifierProvider<MyProvider>.value(value: mockProvider),
    ],
    child: MaterialApp(
      home: Scaffold(body: child),
    ),
  );
}
```

### Finding Nested Widgets
```dart
// Find widget inside another widget
final button = find.descendant(
  of: find.byType(Card),
  matching: find.byType(ElevatedButton),
);
```

## Suggested Additional Widget Tests

Based on the project structure, here are recommended widgets to test next:

### High Priority

1. **BookSection Widget** (`lib/widgets/mainwidget/book_section.dart`)
   - Why: Core functionality for displaying books
   - Tests: Book display, layout, tap handling

2. **HomeHeader Widget** (`lib/widgets/mainwidget/home_header.dart`)
   - Why: Main navigation component
   - Tests: User info display, navigation buttons

3. **ProfileHeader Widget** (`lib/widgets/profile/profile_header.dart`)
   - Why: User profile display
   - Tests: Avatar, name, stats display

4. **BottomAppBar Widget** (`lib/widgets/common/bottom_app_bar.dart`)
   - Why: Main navigation
   - Tests: Navigation buttons, active state

### Medium Priority

5. **ReadingProgressIndicator** (`lib/widgets/profile/reading_progress_indicator.dart`)
   - Why: Shows user progress
   - Tests: Progress calculation, display

6. **AnalyticsDashboard** (`lib/widgets/profile/analytics_dashboard.dart`)
   - Why: Complex data visualization
   - Tests: Chart display, data accuracy

7. **ThemeModeToggle** (`lib/widgets/profile/theme_mode_toggle.dart`)
   - Why: User preference
   - Tests: Toggle state, theme switching

8. **Books Widget** (`lib/widgets/common/books.dart`)
   - Why: Book display component
   - Tests: Book list, grid display

### Lower Priority (but still valuable)

9. **Onboarding Widgets** (`lib/widgets/onboarding/`)
   - Why: First-time user experience
   - Tests: Slide navigation, completion

10. **Achievement Widgets** (`lib/widgets/profile/achievements/`)
    - Why: User engagement
    - Tests: Badge display, unlock state

11. **Slideshow Widgets** (`lib/widgets/slideshow/`)
    - Why: Reading experience
    - Tests: Slide navigation, content display

## Testing Best Practices

1. **Descriptive Test Names**: Use clear, action-oriented names
   ```dart
   testWidgets('should display error message when email is invalid', ...)
   ```

2. **Arrange-Act-Assert Pattern**: Structure tests clearly
   ```dart
   // ARRANGE: Setup
   final widget = MyWidget();
   
   // ACT: Perform action
   await tester.tap(find.byType(Button));
   
   // ASSERT: Verify result
   expect(find.text('Success'), findsOneWidget);
   ```

3. **Test One Thing**: Each test should verify a single behavior

4. **Use setUp() and tearDown()**: Initialize and clean up test data

5. **Mock External Dependencies**: Use mocks for APIs, databases, etc.

6. **Test Edge Cases**: Empty lists, null values, extreme inputs

7. **Add Comments**: Explain complex test logic

## Troubleshooting

### Common Issues

**Issue**: Widget not found
```
Expected: exactly one matching node in the widget tree
Actual: _WidgetTypeFinder:<zero widgets with type "MyWidget">
```
**Solution**: Ensure you've called `pumpWidget()` and the widget is actually rendered.

**Issue**: Async operation not completing
**Solution**: Use `pumpAndSettle()` instead of `pump()` to wait for async operations.

**Issue**: Can't find text in obscured field
**Solution**: This is expected for password fields with `obscureText: true`.

**Issue**: Provider not found
**Solution**: Wrap your widget with the appropriate Provider in `makeTestableWidget()`.

## Resources

- [Flutter Widget Testing Documentation](https://flutter.dev/docs/cookbook/testing/widget/introduction)
- [Flutter Testing Guide](https://flutter.dev/docs/testing)
- [Mockito Package](https://pub.dev/packages/mockito)
- [Flutter Test API Reference](https://api.flutter.dev/flutter/flutter_test/flutter_test-library.html)

## Contributing

When adding new widget tests:
1. Follow the existing structure and naming conventions
2. Add comprehensive comments explaining the test purpose
3. Update this README with the new test information
4. Ensure all tests pass before committing

## Test Coverage Goals

Current coverage:
- Authentication widgets: ✅ Login, ✅ Signup
- Main widgets: ✅ Continue Reading Card
- Profile widgets: ✅ Favorite Genres Card

Target coverage: 80%+ for all widgets

---

Last updated: October 2025
