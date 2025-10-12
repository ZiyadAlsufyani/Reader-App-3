import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reader_app/widgets/auth/signup_form.dart';

/// Widget Test for SignUpForm
/// 
/// This test suite verifies the SignUpForm widget's UI elements and behavior.
/// It tests:
/// - Widget rendering and presence of all form fields
/// - User input handling for multiple fields
/// - Checkbox interaction for terms and conditions
/// - Form validation
/// - Button state based on checkbox
void main() {
  group('SignUpForm Widget Tests', () {
    /// Helper function to wrap the widget with MaterialApp for testing
    /// This provides the necessary context and theme for the widget
    Widget makeTestableWidget(Widget child) {
      return MaterialApp(
        home: Scaffold(
          body: child,
        ),
      );
    }

    testWidgets('should render all required UI elements',
        (WidgetTester tester) async {
      // ARRANGE: Build the widget tree
      await tester.pumpWidget(makeTestableWidget(const SignUpForm()));

      // ACT & ASSERT: Verify that all expected widgets are present

      // Check for name field
      expect(find.text('الاسم'), findsOneWidget);

      // Check for email field
      expect(find.text('البريد الإلكتروني'), findsOneWidget);

      // Check for password field
      expect(find.text('كلمة المرور'), findsOneWidget);

      // Check for confirm password field
      expect(find.text('تأكيد كلمة المرور'), findsOneWidget);

      // Check for terms and conditions checkbox text
      expect(find.text('أوافق على الشروط والأحكام وسياسة الخصوصية'), findsOneWidget);

      // Check for the sign-up button
      expect(find.text('إنشاء حساب'), findsOneWidget);

      // Check for "Already have an account?" text
      expect(find.text('هل لديك حساب بالفعل؟ '), findsOneWidget);

      // Check for "Login" link
      expect(find.text('سجل دخول'), findsOneWidget);

      // Verify that there are exactly 4 TextFormField widgets
      expect(find.byType(TextFormField), findsNWidgets(4));

      // Verify that there is one checkbox
      expect(find.byType(Checkbox), findsOneWidget);

      // Verify that there is one ElevatedButton (sign-up button)
      expect(find.byType(ElevatedButton), findsOneWidget);
    });

    testWidgets('should accept text input in name field',
        (WidgetTester tester) async {
      // ARRANGE: Build the widget
      await tester.pumpWidget(makeTestableWidget(const SignUpForm()));

      // ACT: Find the name field (first TextFormField) and enter text
      final nameField = find.byType(TextFormField).at(0);
      await tester.enterText(nameField, 'أحمد محمد');

      // Wait for the widget to rebuild after text input
      await tester.pump();

      // ASSERT: Verify that the text was entered correctly
      expect(find.text('أحمد محمد'), findsOneWidget);
    });

    testWidgets('should accept text input in email field',
        (WidgetTester tester) async {
      // ARRANGE: Build the widget
      await tester.pumpWidget(makeTestableWidget(const SignUpForm()));

      // ACT: Find the email field (second TextFormField) and enter text
      final emailField = find.byType(TextFormField).at(1);
      await tester.enterText(emailField, 'test@example.com');

      // Wait for rebuild
      await tester.pump();

      // ASSERT: Verify text was entered
      expect(find.text('test@example.com'), findsOneWidget);
    });

    testWidgets('should accept text input in password field',
        (WidgetTester tester) async {
      // ARRANGE: Build the widget
      await tester.pumpWidget(makeTestableWidget(const SignUpForm()));

      // ACT: Find the password field (third TextFormField) and enter text
      final passwordField = find.byType(TextFormField).at(2);
      await tester.enterText(passwordField, 'Password123!');

      // Wait for rebuild
      await tester.pump();

      // ASSERT: Verify text was entered
      expect(find.text('Password123!'), findsOneWidget);
    });

    testWidgets('should accept text input in confirm password field',
        (WidgetTester tester) async {
      // ARRANGE: Build the widget
      await tester.pumpWidget(makeTestableWidget(const SignUpForm()));

      // ACT: Find the confirm password field (fourth TextFormField) and enter text
      final confirmPasswordField = find.byType(TextFormField).at(3);
      await tester.enterText(confirmPasswordField, 'Password123!');

      // Wait for rebuild
      await tester.pump();

      // ASSERT: Verify text was entered
      expect(find.text('Password123!'), findsNWidgets(1));
    });

    testWidgets('checkbox should start unchecked', (WidgetTester tester) async {
      // ARRANGE: Build the widget
      await tester.pumpWidget(makeTestableWidget(const SignUpForm()));

      // ACT: Find the checkbox
      final checkbox = find.byType(Checkbox);

      // ASSERT: Verify checkbox exists and is initially unchecked
      expect(checkbox, findsOneWidget);
      final checkboxWidget = tester.widget<Checkbox>(checkbox);
      expect(checkboxWidget.value, isFalse);
    });

    testWidgets('should toggle checkbox when tapped',
        (WidgetTester tester) async {
      // ARRANGE: Build the widget
      await tester.pumpWidget(makeTestableWidget(const SignUpForm()));

      // ACT: Find and tap the checkbox
      final checkbox = find.byType(Checkbox);
      await tester.tap(checkbox);

      // Wait for the widget to rebuild with new state
      await tester.pump();

      // ASSERT: Verify checkbox is now checked
      final checkboxWidget = tester.widget<Checkbox>(checkbox);
      expect(checkboxWidget.value, isTrue);
    });

    testWidgets('sign-up button should be disabled when checkbox is unchecked',
        (WidgetTester tester) async {
      // ARRANGE: Build the widget
      await tester.pumpWidget(makeTestableWidget(const SignUpForm()));

      // ACT: Find the sign-up button
      final signUpButton = find.byType(ElevatedButton);
      final elevatedButton = tester.widget<ElevatedButton>(signUpButton);

      // ASSERT: Verify button is disabled (onPressed is null when disabled)
      expect(elevatedButton.onPressed, isNull);
    });

    testWidgets('sign-up button should be enabled when checkbox is checked',
        (WidgetTester tester) async {
      // ARRANGE: Build the widget
      await tester.pumpWidget(makeTestableWidget(const SignUpForm()));

      // ACT: Check the checkbox to enable the button
      final checkbox = find.byType(Checkbox);
      await tester.tap(checkbox);
      await tester.pump();

      // Find the sign-up button after state change
      final signUpButton = find.byType(ElevatedButton);
      final elevatedButton = tester.widget<ElevatedButton>(signUpButton);

      // ASSERT: Verify button is now enabled (onPressed is not null)
      expect(elevatedButton.onPressed, isNotNull);
    });

    testWidgets('should have a form with validation',
        (WidgetTester tester) async {
      // ARRANGE: Build the widget
      await tester.pumpWidget(makeTestableWidget(const SignUpForm()));

      // ACT & ASSERT: Verify that a Form widget exists
      expect(find.byType(Form), findsOneWidget);
    });

    testWidgets('should fill all fields and check terms',
        (WidgetTester tester) async {
      // ARRANGE: Build the widget
      await tester.pumpWidget(makeTestableWidget(const SignUpForm()));

      // ACT: Fill all form fields
      await tester.enterText(find.byType(TextFormField).at(0), 'أحمد محمد');
      await tester.enterText(
          find.byType(TextFormField).at(1), 'ahmed@example.com');
      await tester.enterText(find.byType(TextFormField).at(2), 'Password123!');
      await tester.enterText(find.byType(TextFormField).at(3), 'Password123!');

      // Check the terms checkbox
      await tester.tap(find.byType(Checkbox));
      await tester.pump();

      // ASSERT: Verify all inputs are present
      expect(find.text('أحمد محمد'), findsOneWidget);
      expect(find.text('ahmed@example.com'), findsOneWidget);
      // Password appears twice (password field and confirm password field)
      expect(find.text('Password123!'), findsNWidgets(2));

      // Verify checkbox is checked
      final checkboxWidget = tester.widget<Checkbox>(find.byType(Checkbox));
      expect(checkboxWidget.value, isTrue);

      // Verify sign-up button is enabled
      final elevatedButton =
          tester.widget<ElevatedButton>(find.byType(ElevatedButton));
      expect(elevatedButton.onPressed, isNotNull);
    });

    testWidgets('should have login redirect button',
        (WidgetTester tester) async {
      // ARRANGE: Build the widget
      await tester.pumpWidget(makeTestableWidget(const SignUpForm()));

      // ACT: Find the login button
      final loginButton = find.text('سجل دخول');

      // ASSERT: Verify it exists and is inside a TextButton
      expect(loginButton, findsOneWidget);
      final textButton = find.ancestor(
        of: loginButton,
        matching: find.byType(TextButton),
      );
      expect(textButton, findsOneWidget);
    });
  });
}
