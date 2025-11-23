import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reader_app/core/constants.dart';

void main() {
  group('LightConstants', () {
    late LightConstants lightConstants;

    setUp(() {
      lightConstants = LightConstants();
    });

    test('should have valid background color', () {
      expect(lightConstants.backgroundColor, isA<Color>());
      expect(lightConstants.backgroundColor, const Color(0xFFF9FAFB));
    });

    test('should have valid book background color', () {
      expect(lightConstants.bookBackgroundColor, isA<Color>());
      expect(lightConstants.bookBackgroundColor, const Color(0xFFFFFFFF));
    });

    test('should have valid primary button color', () {
      expect(lightConstants.primaryButtonColor, isA<Color>());
      expect(lightConstants.primaryButtonColor, const Color.fromARGB(255, 58, 91, 145));
    });

    test('should have valid secondary button color', () {
      expect(lightConstants.secondlyButtonColor, isA<Color>());
      expect(lightConstants.secondlyButtonColor, const Color(0xFFE5E7EB));
    });

    test('should have valid side button color', () {
      expect(lightConstants.sideButtonColor, isA<Color>());
      expect(lightConstants.sideButtonColor, const Color(0xFF6B7280));
    });

    test('should have valid subtitle text color', () {
      expect(lightConstants.subtitleTextColor, isA<Color>());
      expect(lightConstants.subtitleTextColor, const Color(0xFF374151));
    });

    test('should have valid side text color', () {
      expect(lightConstants.sideTextColor, isA<Color>());
      expect(lightConstants.sideTextColor, const Color(0xFF6B7280));
    });

    test('all colors should be opaque', () {
      expect(lightConstants.backgroundColor.opacity, 1.0);
      expect(lightConstants.bookBackgroundColor.opacity, 1.0);
      expect(lightConstants.primaryButtonColor.opacity, 1.0);
      expect(lightConstants.secondlyButtonColor.opacity, 1.0);
      expect(lightConstants.sideButtonColor.opacity, 1.0);
      expect(lightConstants.subtitleTextColor.opacity, 1.0);
      expect(lightConstants.sideTextColor.opacity, 1.0);
    });

    test('button colors should be different', () {
      expect(lightConstants.primaryButtonColor, isNot(lightConstants.secondlyButtonColor));
      expect(lightConstants.primaryButtonColor, isNot(lightConstants.sideButtonColor));
      expect(lightConstants.secondlyButtonColor, isNot(lightConstants.sideButtonColor));
    });

    test('text colors should be different', () {
      expect(lightConstants.subtitleTextColor, isNot(lightConstants.sideTextColor));
    });

    test('background colors should be different', () {
      expect(lightConstants.backgroundColor, isNot(lightConstants.bookBackgroundColor));
    });
  });

  group('DarkConstants', () {
    late DarkConstants darkConstants;

    setUp(() {
      darkConstants = DarkConstants();
    });

    test('should have valid background color', () {
      expect(darkConstants.backgroundColor, isA<Color>());
      expect(darkConstants.backgroundColor, const Color(0xFF111827));
    });

    test('should have valid book background color', () {
      expect(darkConstants.bookBackgroundColor, isA<Color>());
      expect(darkConstants.bookBackgroundColor, const Color(0xFF1F2937));
    });

    test('should have valid primary button color', () {
      expect(darkConstants.primaryButtonColor, isA<Color>());
      expect(darkConstants.primaryButtonColor, const Color(0xFF3B82F6));
    });

    test('should have valid secondary button color', () {
      expect(darkConstants.secondlyButtonColor, isA<Color>());
      expect(darkConstants.secondlyButtonColor, const Color(0xFF3E4C59));
    });

    test('should have valid side button color', () {
      expect(darkConstants.sideButtonColor, isA<Color>());
      expect(darkConstants.sideButtonColor, const Color(0xFF9CA3AF));
    });

    test('should have valid subtitle text color', () {
      expect(darkConstants.subtitleTextColor, isA<Color>());
      expect(darkConstants.subtitleTextColor, const Color(0xFF9CA3AF));
    });

    test('should have valid side text color', () {
      expect(darkConstants.sideTextColor, isA<Color>());
      expect(darkConstants.sideTextColor, const Color(0xFF999999));
    });

    test('all colors should be opaque', () {
      expect(darkConstants.backgroundColor.opacity, 1.0);
      expect(darkConstants.bookBackgroundColor.opacity, 1.0);
      expect(darkConstants.primaryButtonColor.opacity, 1.0);
      expect(darkConstants.secondlyButtonColor.opacity, 1.0);
      expect(darkConstants.sideButtonColor.opacity, 1.0);
      expect(darkConstants.subtitleTextColor.opacity, 1.0);
      expect(darkConstants.sideTextColor.opacity, 1.0);
    });

    test('dark theme background should be darker than light theme', () {
      final lightConstants = LightConstants();
      
      // Compare luminance - dark theme should have lower luminance
      expect(
        darkConstants.backgroundColor.computeLuminance(),
        lessThan(lightConstants.backgroundColor.computeLuminance()),
      );
    });

    test('button colors should be different', () {
      expect(darkConstants.primaryButtonColor, isNot(darkConstants.secondlyButtonColor));
      expect(darkConstants.primaryButtonColor, isNot(darkConstants.sideButtonColor));
      expect(darkConstants.secondlyButtonColor, isNot(darkConstants.sideButtonColor));
    });

    test('background colors should be different', () {
      expect(darkConstants.backgroundColor, isNot(darkConstants.bookBackgroundColor));
    });
  });

  group('Constants Comparison', () {
    late LightConstants lightConstants;
    late DarkConstants darkConstants;

    setUp(() {
      lightConstants = LightConstants();
      darkConstants = DarkConstants();
    });

    test('light and dark themes should have different colors', () {
      expect(lightConstants.backgroundColor, isNot(darkConstants.backgroundColor));
      expect(lightConstants.primaryButtonColor, isNot(darkConstants.primaryButtonColor));
      expect(lightConstants.subtitleTextColor, isNot(darkConstants.subtitleTextColor));
    });

    test('light theme should be lighter overall', () {
      expect(
        lightConstants.backgroundColor.computeLuminance(),
        greaterThan(darkConstants.backgroundColor.computeLuminance()),
      );
      
      expect(
        lightConstants.bookBackgroundColor.computeLuminance(),
        greaterThan(darkConstants.bookBackgroundColor.computeLuminance()),
      );
    });

    test('both themes should have sufficient contrast', () {
      // Primary button should have good contrast with background
      final lightContrast = _calculateContrast(
        lightConstants.primaryButtonColor,
        lightConstants.backgroundColor,
      );
      final darkContrast = _calculateContrast(
        darkConstants.primaryButtonColor,
        darkConstants.backgroundColor,
      );

      expect(lightContrast, greaterThan(1.5)); // Basic contrast check
      expect(darkContrast, greaterThan(1.5));
    });
  });

  group('Color Property Tests', () {
    test('color values should be within valid range', () {
      final lightConstants = LightConstants();
      
      expect(lightConstants.backgroundColor.red, inInclusiveRange(0, 255));
      expect(lightConstants.backgroundColor.green, inInclusiveRange(0, 255));
      expect(lightConstants.backgroundColor.blue, inInclusiveRange(0, 255));
      expect(lightConstants.backgroundColor.alpha, inInclusiveRange(0, 255));
    });

    test('should handle color equality correctly', () {
      final constants1 = LightConstants();
      final constants2 = LightConstants();

      expect(constants1.backgroundColor, equals(constants2.backgroundColor));
      expect(constants1.primaryButtonColor, equals(constants2.primaryButtonColor));
    });
  });
}

// Helper function to calculate contrast ratio
double _calculateContrast(Color color1, Color color2) {
  final luminance1 = color1.computeLuminance();
  final luminance2 = color2.computeLuminance();
  
  final lighter = luminance1 > luminance2 ? luminance1 : luminance2;
  final darker = luminance1 > luminance2 ? luminance2 : luminance1;
  
  return (lighter + 0.05) / (darker + 0.05);
}
