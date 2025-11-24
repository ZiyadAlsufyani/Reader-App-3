import 'package:flutter_test/flutter_test.dart';
import 'package:reader_app/providers/theme_provider.dart';
import 'package:flutter/material.dart';

/// Unit Tests for ThemeProvider
/// 
/// Tests the theme management functionality including:
/// - Theme mode initialization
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
  });
}
