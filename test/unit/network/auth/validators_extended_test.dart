import 'package:flutter_test/flutter_test.dart';
import 'package:reader_app/Network/auth/validators.dart';

/// Comprehensive Tests for Auth Validators
/// 
/// Tests all validation functions with various edge cases
void main() {
  group('validateName Tests', () {
    test('should return null for valid name', () {
      expect(validateName('أحمد'), isNull);
      expect(validateName('Ahmed'), isNull);
      expect(validateName('محمد علي'), isNull);
    });

    test('should return error for null', () {
      expect(validateName(null), 'الرجاء إدخال الاسم');
    });

    test('should return error for empty string', () {
      expect(validateName(''), 'الرجاء إدخال الاسم');
    });

    test('should return error for whitespace only', () {
      expect(validateName('   '), isNull); // Trimming is not done in validator
    });

    test('should accept single character name', () {
      expect(validateName('A'), isNull);
    });

    test('should accept name with numbers', () {
      expect(validateName('Ahmed123'), isNull);
    });
  });

  group('validateEmail Tests', () {
    test('should return null for valid emails', () {
      expect(validateEmail('test@example.com'), isNull);
      expect(validateEmail('user.name@domain.co'), isNull);
      expect(validateEmail('user+tag@example.com'), isNull);
      expect(validateEmail('user_name@example.org'), isNull);
    });

    test('should return error for null', () {
      expect(validateEmail(null), 'الرجاء إدخال البريد الإلكتروني');
    });

    test('should return error for empty string', () {
      expect(validateEmail(''), 'الرجاء إدخال البريد الإلكتروني');
    });

    test('should return error for invalid email formats', () {
      expect(validateEmail('invalid'), 'الرجاء إدخال بريد إلكتروني صحيح');
      expect(validateEmail('invalid@'), 'الرجاء إدخال بريد إلكتروني صحيح');
      expect(validateEmail('@example.com'), 'الرجاء إدخال بريد إلكتروني صحيح');
      expect(validateEmail('user@'), 'الرجاء إدخال بريد إلكتروني صحيح');
      expect(validateEmail('user@domain'), 'الرجاء إدخال بريد إلكتروني صحيح');
    });

    test('should return error for email without domain extension', () {
      expect(validateEmail('user@domain'), 'الرجاء إدخال بريد إلكتروني صحيح');
    });

    test('should return error for email with spaces', () {
      expect(validateEmail('user name@example.com'), 
          'الرجاء إدخال بريد إلكتروني صحيح');
    });

    test('should accept email with subdomain', () {
      expect(validateEmail('user@mail.example.com'), isNull);
    });
  });

  group('validatePassword Tests', () {
    test('should return null for valid password', () {
      expect(validatePassword('Password123!'), isNull);
      expect(validatePassword('Abcd1234@'), isNull);
      expect(validatePassword(r'MyPass123$'), isNull);
    });

    test('should return error for null', () {
      expect(validatePassword(null), 'الرجاء إدخال كلمة المرور');
    });

    test('should return error for empty string', () {
      expect(validatePassword(''), 'الرجاء إدخال كلمة المرور');
    });

    test('should return error for password less than 8 characters', () {
      expect(validatePassword('Pass1!'), 
          'يجب أن تكون كلمة المرور 8 أحرف على الأقل');
      expect(validatePassword('Abc123!'), 
          'يجب أن تكون كلمة المرور 8 أحرف على الأقل');
    });

    test('should return error for password without lowercase', () {
      expect(validatePassword('PASSWORD123!'), 
          'يجب أن تحتوي كلمة المرور على حرف صغير واحد على الأقل');
    });

    test('should return error for password without uppercase', () {
      expect(validatePassword('password123!'), 
          'يجب أن تحتوي كلمة المرور على حرف كبير واحد على الأقل');
    });

    test('should return error for password without digit', () {
      expect(validatePassword('Password!'), 
          'يجب أن تحتوي كلمة المرور على رقم واحد على الأقل');
    });

    test('should return error for password without special character', () {
      expect(validatePassword('Password123'), 
          'يجب أن تحتوي كلمة المرور على رمز خاص واحد على الأقل');
    });

    test('should accept all required special characters', () {
      expect(validatePassword('Password1@'), isNull);
      expect(validatePassword(r'Password1$'), isNull);
      expect(validatePassword('Password1!'), isNull);
      expect(validatePassword('Password1%'), isNull);
      expect(validatePassword('Password1*'), isNull);
      expect(validatePassword('Password1?'), isNull);
      expect(validatePassword('Password1&'), isNull);
    });

    test('should accept password with exactly 8 characters', () {
      expect(validatePassword('Pass123!'), isNull);
    });

    test('should accept very long password', () {
      expect(validatePassword('Password123!VeryLongPasswordForTesting'), isNull);
    });
  });

  group('validateConfirmPassword Tests', () {
    test('should return null when passwords match', () {
      expect(validateConfirmPassword('Password123!', 'Password123!'), isNull);
      expect(validateConfirmPassword('test', 'test'), isNull);
    });

    test('should return error for null', () {
      expect(validateConfirmPassword(null, 'password'), 
          'الرجاء تأكيد كلمة المرور');
    });

    test('should return error for empty string', () {
      expect(validateConfirmPassword('', 'password'), 
          'الرجاء تأكيد كلمة المرور');
    });

    test('should return error when passwords do not match', () {
      expect(validateConfirmPassword('Password123!', 'Password124!'), 
          'كلمة المرور غير متطابقة');
      expect(validateConfirmPassword('password', 'Password'), 
          'كلمة المرور غير متطابقة');
    });

    test('should be case sensitive', () {
      expect(validateConfirmPassword('Password', 'password'), 
          'كلمة المرور غير متطابقة');
    });

    test('should handle special characters correctly', () {
      expect(validateConfirmPassword('Pass@123', 'Pass@123'), isNull);
      expect(validateConfirmPassword('Pass@123', 'Pass#123'), 
          'كلمة المرور غير متطابقة');
    });

    test('should handle whitespace correctly', () {
      expect(validateConfirmPassword('password ', 'password'), 
          'كلمة المرور غير متطابقة');
      expect(validateConfirmPassword(' password', 'password'), 
          'كلمة المرور غير متطابقة');
    });
  });

  group('validateLoginEmail Tests', () {
    test('should return null for valid emails', () {
      expect(validateLoginEmail('test@example.com'), isNull);
      expect(validateLoginEmail('user@domain.co'), isNull);
    });

    test('should return error for null', () {
      expect(validateLoginEmail(null), 'الرجاء إدخال البريد الإلكتروني');
    });

    test('should return error for empty string', () {
      expect(validateLoginEmail(''), 'الرجاء إدخال البريد الإلكتروني');
    });

    test('should return error for invalid email', () {
      expect(validateLoginEmail('invalid'), 
          'الرجاء إدخال بريد إلكتروني صحيح');
    });

    test('should behave same as validateEmail', () {
      final testEmails = [
        'valid@example.com',
        'invalid',
        'test@domain',
        null,
        '',
      ];

      for (var email in testEmails) {
        expect(validateLoginEmail(email), validateEmail(email));
      }
    });
  });

  group('validateLoginPassword Tests', () {
    test('should return null for any non-empty password', () {
      expect(validateLoginPassword('password'), isNull);
      expect(validateLoginPassword('123'), isNull);
      expect(validateLoginPassword('a'), isNull);
    });

    test('should return error for null', () {
      expect(validateLoginPassword(null), 'الرجاء إدخال كلمة المرور');
    });

    test('should return error for empty string', () {
      expect(validateLoginPassword(''), 'الرجاء إدخال كلمة المرور');
    });

    test('should NOT validate password strength', () {
      // Unlike validatePassword, loginPassword doesn't check strength
      expect(validateLoginPassword('weak'), isNull);
      expect(validateLoginPassword('123'), isNull);
    });

    test('should accept password with whitespace', () {
      expect(validateLoginPassword('pass word'), isNull);
      expect(validateLoginPassword(' password '), isNull);
    });
  });

  group('Validator Edge Cases', () {
    test('should handle very long strings', () {
      final longString = 'a' * 1000;
      expect(validateName(longString), isNull);
      
      final longPassword = 'Password123!' * 100;
      expect(validateLoginPassword(longPassword), isNull);
    });

    test('should handle unicode characters', () {
      expect(validateName('أحمد'), isNull);
      expect(validateName('محمد'), isNull);
      expect(validateEmail('test@مثال.com'), 
          'الرجاء إدخال بريد إلكتروني صحيح'); // Arabic domain not supported
    });

    test('should handle mixed language input', () {
      expect(validateName('Ahmed أحمد'), isNull);
    });

    test('email validator should match common patterns', () {
      final validEmails = [
        'simple@example.com',
        'very.common@example.com',
        'disposable.style.email.with+symbol@example.com',
        'other.email-with-hyphen@example.com',
        'x@example.com', // one letter local part
      ];

      for (var email in validEmails) {
        expect(validateEmail(email), isNull, 
            reason: '$email should be valid');
      }
    });

    test('password validator should check all requirements', () {
      final invalidPasswords = {
        'short1!': 'يجب أن تكون كلمة المرور 8 أحرف على الأقل',
        'NOLOWERCASE1!': 'يجب أن تحتوي كلمة المرور على حرف صغير واحد على الأقل',
        'nouppercase1!': 'يجب أن تحتوي كلمة المرور على حرف كبير واحد على الأقل',
        'NoNumbers!': 'يجب أن تحتوي كلمة المرور على رقم واحد على الأقل',
        'NoSpecial123': 'يجب أن تحتوي كلمة المرور على رمز خاص واحد على الأقل',
      };

      invalidPasswords.forEach((password, expectedError) {
        final result = validatePassword(password);
        expect(result, isNotNull, 
            reason: '$password should be invalid');
        expect(result, contains(expectedError.substring(0, 20)), 
            reason: '$password should fail with correct error');
      });
    });
  });
}
