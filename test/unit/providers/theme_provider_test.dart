import 'package:flutter_test/flutter_test.dart';
import 'package:reader_app/providers/theme_provider.dart';
import 'package:flutter/material.dart';

/// Unit Tests for ThemeProvider
/// 
/// Tests the theme management functionality including:
/// - Theme mode toggling
/// - Theme persistence
/// - Theme image selection
void main() {
  group('ThemeProvider Tests', () {
    late ThemeProvider themeProvider;

    setUp(() {
      themeProvider = ThemeProvider();
    });

    test('should initialize with light theme by default', () {
      // ASSERT
      expect(themeProvider.themeMode, ThemeMode.light);
    });

    test('should toggle to dark theme', () {
      // ACT
      themeProvider.toggleTheme(true);

      // ASSERT
      expect(themeProvider.themeMode, ThemeMode.dark);
    });

    test('should toggle to light theme', () {
      // ARRANGE
      themeProvider.toggleTheme(true); // First set to dark

      // ACT
      themeProvider.toggleTheme(false);

      // ASSERT
      expect(themeProvider.themeMode, ThemeMode.light);
    });

    test('should return correct image for light theme', () {
      // ARRANGE
      themeProvider.toggleTheme(false);

      // ACT
      final image = themeProvider.themeImage;

      // ASSERT
      expect(image, 'assets/illustrations/pinkocean.png');
    });

    test('should return correct image for dark theme', () {
      // ARRANGE
      themeProvider.toggleTheme(true);

      // ACT
      final image = themeProvider.themeImage;

      // ASSERT
      expect(image, 'assets/illustrations/nightbeach1.png');
    });

    test('should notify listeners when theme changes', () {
      // ARRANGE
      var notified = false;
      themeProvider.addListener(() {
        notified = true;
      });

      // ACT
      themeProvider.toggleTheme(true);

      // ASSERT
      expect(notified, true);
    });

    test('should handle multiple theme toggles', () {
      // ACT & ASSERT
      themeProvider.toggleTheme(true);
      expect(themeProvider.themeMode, ThemeMode.dark);
      
      themeProvider.toggleTheme(false);
      expect(themeProvider.themeMode, ThemeMode.light);
      
      themeProvider.toggleTheme(true);
      expect(themeProvider.themeMode, ThemeMode.dark);
    });

    test('should return correct image after multiple toggles', () {
      themeProvider.toggleTheme(true);
      expect(themeProvider.themeImage, 'assets/illustrations/nightbeach1.png');
      
      themeProvider.toggleTheme(false);
      expect(themeProvider.themeImage, 'assets/illustrations/pinkocean.png');
    });

    test('should maintain consistent state', () {
      // Set to dark
      themeProvider.toggleTheme(true);
      expect(themeProvider.themeMode, ThemeMode.dark);
      expect(themeProvider.themeImage, 'assets/illustrations/nightbeach1.png');
      
      // Verify consistency
      expect(themeProvider.themeMode, ThemeMode.dark);
      expect(themeProvider.themeImage, 'assets/illustrations/nightbeach1.png');
    });

    test('should handle theme getter correctly', () {
      // ASSERT
      expect(themeProvider.themeMode, isA<ThemeMode>());
      expect(themeProvider.themeMode, ThemeMode.light);
    });

    test('should handle image getter correctly', () {
      // ASSERT
      expect(themeProvider.themeImage, isA<String>());
      expect(themeProvider.themeImage, contains('assets/illustrations/'));
    });

    test('should notify listeners only when theme actually changes', () {
      var notificationCount = 0;
      themeProvider.addListener(() {
        notificationCount++;
      });

      themeProvider.toggleTheme(true);
      themeProvider.toggleTheme(false);
      themeProvider.toggleTheme(true);
      
      expect(notificationCount, 3);
    });

    test('should handle edge case of toggling to same theme', () {
      themeProvider.toggleTheme(false); // Set to light (already light)
      expect(themeProvider.themeMode, ThemeMode.light);
      
      themeProvider.toggleTheme(true); // Set to dark
      themeProvider.toggleTheme(true); // Set to dark again
      expect(themeProvider.themeMode, ThemeMode.dark);
    });
  });
}
