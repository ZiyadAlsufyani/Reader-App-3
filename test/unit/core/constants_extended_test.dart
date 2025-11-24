import 'package:flutter_test/flutter_test.dart';
import 'package:reader_app/core/constants.dart';
import 'package:flutter/material.dart';

/// Unit Tests for Constants
/// 
/// Tests the theme constants (light and dark) used throughout the app
void main() {
  group('LightConstants Tests', () {
    late LightConstants lightConstants;

    setUp(() {
      lightConstants = LightConstants();
    });

    test('should have correct background color', () {
      expect(lightConstants.backgroundColor, const Color(0xFFF9FAFB));
    });

    test('should have correct book background color', () {
      expect(lightConstants.bookBackgroundColor, const Color(0xFFFFFFFF));
    });

    test('should have correct primary button color', () {
      expect(lightConstants.primaryButtonColor, 
          const Color.fromARGB(255, 58, 91, 145));
    });

    test('should have correct secondary button color', () {
      expect(lightConstants.secondlyButtonColor, const Color(0xFFE5E7EB));
    });

    test('should have correct side button color', () {
      expect(lightConstants.sideButtonColor, const Color(0xFF6B7280));
    });

    test('should have correct subtitle text color', () {
      expect(lightConstants.subtitleTextColor, const Color(0xFF374151));
    });

    test('should have correct side text color', () {
      expect(lightConstants.sideTextColor, const Color(0xFF6B7280));
    });

    test('all colors should be non-null', () {
      expect(lightConstants.backgroundColor, isNotNull);
      expect(lightConstants.bookBackgroundColor, isNotNull);
      expect(lightConstants.primaryButtonColor, isNotNull);
      expect(lightConstants.secondlyButtonColor, isNotNull);
      expect(lightConstants.sideButtonColor, isNotNull);
      expect(lightConstants.subtitleTextColor, isNotNull);
      expect(lightConstants.sideTextColor, isNotNull);
    });
  });

  group('DarkConstants Tests', () {
    late DarkConstants darkConstants;

    setUp(() {
      darkConstants = DarkConstants();
    });

    test('should have correct background color', () {
      expect(darkConstants.backgroundColor, const Color(0xFF111827));
    });

    test('should have correct book background color', () {
      expect(darkConstants.bookBackgroundColor, const Color(0xFF1F2937));
    });

    test('should have correct primary button color', () {
      expect(darkConstants.primaryButtonColor, const Color(0xFF3B82F6));
    });

    test('should have correct secondary button color', () {
      expect(darkConstants.secondlyButtonColor, const Color(0xFF3E4C59));
    });

    test('should have correct side button color', () {
      expect(darkConstants.sideButtonColor, const Color(0xFF9CA3AF));
    });

    test('should have correct subtitle text color', () {
      expect(darkConstants.subtitleTextColor, const Color(0xFF9CA3AF));
    });

    test('should have correct side text color', () {
      expect(darkConstants.sideTextColor, const Color(0xFF999999));
    });

    test('all colors should be non-null', () {
      expect(darkConstants.backgroundColor, isNotNull);
      expect(darkConstants.bookBackgroundColor, isNotNull);
      expect(darkConstants.primaryButtonColor, isNotNull);
      expect(darkConstants.secondlyButtonColor, isNotNull);
      expect(darkConstants.sideButtonColor, isNotNull);
      expect(darkConstants.subtitleTextColor, isNotNull);
      expect(darkConstants.sideTextColor, isNotNull);
    });
  });

  group('Constants Comparison Tests', () {
    test('light and dark constants should have different colors', () {
      final light = LightConstants();
      final dark = DarkConstants();

      expect(light.backgroundColor, isNot(equals(dark.backgroundColor)));
      expect(light.bookBackgroundColor, isNot(equals(dark.bookBackgroundColor)));
      expect(light.primaryButtonColor, isNot(equals(dark.primaryButtonColor)));
    });

    test('should be instantiable multiple times', () {
      final light1 = LightConstants();
      final light2 = LightConstants();

      expect(light1.backgroundColor, equals(light2.backgroundColor));
    });

    test('dark mode should have darker background than light mode', () {
      final light = LightConstants();
      final dark = DarkConstants();

      // Dark background should have lower luminance
      final lightLuminance = light.backgroundColor.computeLuminance();
      final darkLuminance = dark.backgroundColor.computeLuminance();

      expect(darkLuminance, lessThan(lightLuminance));
    });
  });
}
