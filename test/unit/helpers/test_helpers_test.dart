import 'package:flutter_test/flutter_test.dart';
import '../../helpers/test_helpers.dart';

/// Integration tests for validator functions with test helpers
void main() {
  group('Validator Edge Cases with Test Helpers', () {
    test('should validate all test helper valid emails', () {
      for (final email in TestHelpers.validEmails) {
        expect(TestHelpers.isValidEmail(email), true,
            reason: 'Failed for: $email');
      }
    });

    test('should reject all test helper invalid emails', () {
      for (final email in TestHelpers.invalidEmails) {
        expect(TestHelpers.isValidEmail(email), false,
            reason: 'Should reject: $email');
      }
    });

    test('should validate all test helper valid passwords', () {
      for (final password in TestHelpers.validPasswords) {
        expect(TestHelpers.isStrongPassword(password), true,
            reason: 'Failed for: $password');
      }
    });

    test('should reject all test helper invalid passwords', () {
      for (final passwordData in TestHelpers.invalidPasswords) {
        final password = passwordData['password']!;
        final reason = passwordData['reason']!;
        expect(TestHelpers.isStrongPassword(password), false,
            reason: 'Should reject ($reason): $password');
      }
    });
  });

  group('Custom Matchers', () {
    test('containsArabic matcher should work correctly', () {
      expect(TestHelpers.sampleArabicText, containsArabic);
      expect(TestHelpers.sampleArabicTitle, containsArabic);
      expect('Hello World', isNot(containsArabic));
      expect('Test 123', isNot(containsArabic));
    });

    test('isValidEmail matcher should work correctly', () {
      expect('test@example.com', isValidEmail);
      expect('user@domain.co.uk', isValidEmail);
      expect('invalid-email', isNot(isValidEmail));
      expect('@domain.com', isNot(isValidEmail));
    });

    test('isStrongPassword matcher should work correctly', () {
      expect('Password123!', isStrongPassword);
      expect('MyP@ssw0rd', isStrongPassword);
      expect('weak', isNot(isStrongPassword));
      expect('password', isNot(isStrongPassword));
    });
  });

  group('Password Strength Validation Details', () {
    test('should identify missing lowercase', () {
      final checks = TestHelpers.validatePasswordStrength('PASSWORD123!');
      expect(checks['hasLowercase'], false);
      expect(checks['hasUppercase'], true);
      expect(checks['hasDigit'], true);
      expect(checks['hasSpecialChar'], true);
      expect(checks['hasMinLength'], true);
    });

    test('should identify missing uppercase', () {
      final checks = TestHelpers.validatePasswordStrength('password123!');
      expect(checks['hasLowercase'], true);
      expect(checks['hasUppercase'], false);
      expect(checks['hasDigit'], true);
      expect(checks['hasSpecialChar'], true);
    });

    test('should identify missing digit', () {
      final checks = TestHelpers.validatePasswordStrength('Password!');
      expect(checks['hasLowercase'], true);
      expect(checks['hasUppercase'], true);
      expect(checks['hasDigit'], false);
      expect(checks['hasSpecialChar'], true);
    });

    test('should identify missing special character', () {
      final checks = TestHelpers.validatePasswordStrength('Password123');
      expect(checks['hasLowercase'], true);
      expect(checks['hasUppercase'], true);
      expect(checks['hasDigit'], true);
      expect(checks['hasSpecialChar'], false);
    });

    test('should identify insufficient length', () {
      final checks = TestHelpers.validatePasswordStrength('Pass1!');
      expect(checks['hasMinLength'], false);
    });

    test('should pass all checks for strong password', () {
      final checks = TestHelpers.validatePasswordStrength('Password123!');
      expect(checks.values.every((check) => check), true);
    });
  });

  group('Test Data Generation', () {
    test('should generate valid user data', () {
      final userData = TestHelpers.createTestUserData();
      
      expect(userData['id'], isNotNull);
      expect(userData['email'], isNotNull);
      expect(userData['givenName'], isNotNull);
      expect(userData['dailyStreak'], isA<int>());
      expect(userData['lastActive'], isA<DateTime>());
    });

    test('should generate custom user data', () {
      final userData = TestHelpers.createTestUserData(
        id: 'custom-id',
        email: 'custom@example.com',
        givenName: 'Custom User',
        dailyStreak: 10,
      );
      
      expect(userData['id'], 'custom-id');
      expect(userData['email'], 'custom@example.com');
      expect(userData['givenName'], 'Custom User');
      expect(userData['dailyStreak'], 10);
    });

    test('should generate valid read data', () {
      final readData = TestHelpers.createTestReadData();
      
      expect(readData['id'], isNotNull);
      expect(readData['title'], isNotNull);
      expect(readData['description'], isNotNull);
      expect(readData['thumbnailUrl'], isNotNull);
      expect(readData['authorName'], isNotNull);
    });

    test('should generate custom read data', () {
      final readData = TestHelpers.createTestReadData(
        id: 'read-123',
        title: 'Custom Book',
        description: 'Custom Description',
        authorName: 'Custom Author',
      );
      
      expect(readData['id'], 'read-123');
      expect(readData['title'], 'Custom Book');
      expect(readData['description'], 'Custom Description');
      expect(readData['authorName'], 'Custom Author');
    });

    test('should generate valid slide data', () {
      final slideData = TestHelpers.createTestSlideData();
      
      expect(slideData['id'], isNotNull);
      expect(slideData['slideNumber'], isA<int>());
      expect(slideData['text'], isNotNull);
    });

    test('should generate unique IDs', () async {
      final userData1 = TestHelpers.createTestUserData();
      await Future.delayed(Duration(milliseconds: 5)); // Ensure different timestamp
      final userData2 = TestHelpers.createTestUserData();
      
      expect(userData1['id'], isNot(equals(userData2['id'])));
    });
  });

  group('String Generation Utilities', () {
    test('should generate string of specific length', () {
      final str10 = TestHelpers.generateString(10);
      expect(str10.length, 10);
      expect(str10, 'A' * 10);
    });

    test('should generate string with custom character', () {
      final str5 = TestHelpers.generateString(5, 'X');
      expect(str5, 'XXXXX');
    });

    test('should handle zero length', () {
      final str0 = TestHelpers.generateString(0);
      expect(str0, '');
    });

    test('should handle large strings', () {
      final str1000 = TestHelpers.generateString(1000);
      expect(str1000.length, 1000);
    });
  });

  group('Arabic Text Detection', () {
    test('should detect Arabic in sample texts', () {
      expect(TestHelpers.containsArabic(TestHelpers.sampleArabicText), true);
      expect(TestHelpers.containsArabic(TestHelpers.sampleArabicTitle), true);
      expect(TestHelpers.containsArabic(TestHelpers.sampleArabicDescription), true);
    });

    test('should not detect Arabic in English text', () {
      expect(TestHelpers.containsArabic('Hello World'), false);
      expect(TestHelpers.containsArabic('Test 123'), false);
      expect(TestHelpers.containsArabic('email@example.com'), false);
    });

    test('should detect Arabic in mixed text', () {
      expect(TestHelpers.containsArabic('Hello مرحبا World'), true);
      expect(TestHelpers.containsArabic('Test العربية 123'), true);
    });

    test('should handle empty string', () {
      expect(TestHelpers.containsArabic(''), false);
    });
  });

  group('Email Validation Utility', () {
    test('should validate common email formats', () {
      expect(TestHelpers.isValidEmail('test@example.com'), true);
      expect(TestHelpers.isValidEmail('user.name@domain.com'), true);
      expect(TestHelpers.isValidEmail('test_123@subdomain.example.com'), true);
    });

    test('should reject invalid formats', () {
      expect(TestHelpers.isValidEmail('invalid'), false);
      expect(TestHelpers.isValidEmail('@domain.com'), false);
      expect(TestHelpers.isValidEmail('user@'), false);
    });

    test('should handle edge cases', () {
      expect(TestHelpers.isValidEmail(''), false);
      expect(TestHelpers.isValidEmail('user domain@example.com'), false);
    });
  });
}
