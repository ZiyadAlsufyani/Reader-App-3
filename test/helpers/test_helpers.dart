import 'package:flutter_test/flutter_test.dart';

/// Test helper utilities for the Reader App test suite

class TestHelpers {
  /// Generates a list of test email addresses
  static List<String> get validEmails => [
        'test@example.com',
        'user.name@domain.co.uk',
        'test_123@subdomain.example.com',
        'firstname.lastname@company.org',
      ];

  /// Generates a list of invalid email addresses
  static List<String> get invalidEmails => [
        'invalid',
        'invalid@',
        '@domain.com',
        'user@',
        'user domain@example.com',
        'user@domain',
        'user@@domain.com',
        'user+tag@example.com',  // Not supported by current email regex
      ];

  /// Generates a list of valid passwords
  static List<String> get validPasswords => [
        'Password123!',
        'MyP@ssw0rd',
        'Test1234!@#',
        r'aB3$5678',
      ];

  /// Generates a list of invalid passwords (missing requirements)
  static List<Map<String, String>> get invalidPasswords => [
        {'password': 'short1!', 'reason': 'too short'},
        {'password': 'PASSWORD123!', 'reason': 'no lowercase'},
        {'password': 'password123!', 'reason': 'no uppercase'},
        {'password': 'Password!', 'reason': 'no digit'},
        {'password': 'Password123', 'reason': 'no special character'},
      ];

  /// Generates test user data
  static Map<String, dynamic> createTestUserData({
    String? id,
    String? email,
    String? givenName,
    int? dailyStreak,
  }) {
    return {
      'id': id ?? 'test-user-${DateTime.now().millisecondsSinceEpoch}',
      'email': email ?? 'test@example.com',
      'givenName': givenName ?? 'Test User',
      'dailyStreak': dailyStreak ?? 0,
      'lastActive': DateTime.now(),
    };
  }

  /// Generates test read (book) data
  static Map<String, dynamic> createTestReadData({
    String? id,
    String? title,
    String? description,
    String? thumbnailUrl,
    String? authorName,
  }) {
    return {
      'id': id ?? 'test-read-${DateTime.now().millisecondsSinceEpoch}',
      'title': title ?? 'Test Book',
      'description': description ?? 'Test Description',
      'thumbnailUrl': thumbnailUrl ?? 'https://example.com/thumb.jpg',
      'authorName': authorName ?? 'Test Author',
    };
  }

  /// Generates test slide data
  static Map<String, dynamic> createTestSlideData({
    String? id,
    int? slideNumber,
    String? text,
    String? imageUrl,
  }) {
    return {
      'id': id ?? 'test-slide-${DateTime.now().millisecondsSinceEpoch}',
      'slideNumber': slideNumber ?? 1,
      'text': text ?? 'Test slide content',
      'imageUrl': imageUrl,
    };
  }

  /// Wait for async operations to complete
  static Future<void> pumpEventQueue({int times = 20}) async {
    for (int i = 0; i < times; i++) {
      await Future.delayed(Duration.zero);
    }
  }

  /// Generates a string of specific length
  static String generateString(int length, [String char = 'A']) {
    return char * length;
  }

  /// Generates Arabic text for testing
  static String get sampleArabicText => 'هذا نص تجريبي بالعربية';
  static String get sampleArabicTitle => 'كتاب الاختبار';
  static String get sampleArabicDescription => 'وصف الكتاب بالعربية الفصحى';

  /// Checks if a string contains Arabic characters
  static bool containsArabic(String text) {
    return RegExp(r'[\u0600-\u06FF]').hasMatch(text);
  }

  /// Validates email format (simplified)
  static bool isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  /// Validates password strength
  static Map<String, bool> validatePasswordStrength(String password) {
    return {
      'hasMinLength': password.length >= 8,
      'hasLowercase': RegExp(r'(?=.*[a-z])').hasMatch(password),
      'hasUppercase': RegExp(r'(?=.*[A-Z])').hasMatch(password),
      'hasDigit': RegExp(r'(?=.*\d)').hasMatch(password),
      'hasSpecialChar': RegExp(r'(?=.*[@$!%*?&])').hasMatch(password),
    };
  }

  /// Check if all password requirements are met
  static bool isStrongPassword(String password) {
    final checks = validatePasswordStrength(password);
    return checks.values.every((check) => check);
  }
}

/// Matcher for testing Arabic text
class ContainsArabicMatcher extends Matcher {
  const ContainsArabicMatcher();

  @override
  bool matches(dynamic item, Map matchState) {
    if (item is! String) return false;
    return TestHelpers.containsArabic(item);
  }

  @override
  Description describe(Description description) {
    return description.add('contains Arabic characters');
  }
}

/// Custom matcher for valid email format
class IsValidEmailMatcher extends Matcher {
  const IsValidEmailMatcher();

  @override
  bool matches(dynamic item, Map matchState) {
    if (item is! String) return false;
    return TestHelpers.isValidEmail(item);
  }

  @override
  Description describe(Description description) {
    return description.add('is a valid email address');
  }
}

/// Custom matcher for strong password
class IsStrongPasswordMatcher extends Matcher {
  const IsStrongPasswordMatcher();

  @override
  bool matches(dynamic item, Map matchState) {
    if (item is! String) return false;
    return TestHelpers.isStrongPassword(item);
  }

  @override
  Description describe(Description description) {
    return description.add('is a strong password');
  }
}

// Custom matchers
const containsArabic = ContainsArabicMatcher();
const isValidEmail = IsValidEmailMatcher();
const isStrongPassword = IsStrongPasswordMatcher();
