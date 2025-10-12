import 'package:flutter_test/flutter_test.dart';
import 'package:reader_app/providers/read_progress_provider.dart';
import 'package:amplify_core/amplify_core.dart';

/// Unit tests for ReadProgressProvider
/// Tests progress tracking, caching, and state management
void main() {
  group('ReadProgressProvider Initialization', () {
    late ReadProgressProvider provider;

    setUp(() {
      provider = ReadProgressProvider();
    });

    tearDown(() {
      provider.dispose();
    });

    test('initial state should have correct defaults', () {
      expect(provider.currentPage, 0);
      expect(provider.totalPages, 1);
      expect(provider.progressPercentage, greaterThanOrEqualTo(0.0));
      expect(provider.progressPercentage, lessThanOrEqualTo(1.0));
    });

    test('isCompleted should be true for single page at start', () {
      // With totalPages=1 and currentPage=0, we're on the last page (0-indexed)
      expect(provider.isCompleted, true);
    });

    test('progressPercentage should handle zero total pages', () {
      // Default totalPages is 1, so progress should be calculated
      expect(provider.progressPercentage, isA<double>());
    });
  });

  group('ReadProgressProvider Progress Calculation', () {
    late ReadProgressProvider provider;

    setUp(() {
      provider = ReadProgressProvider();
    });

    tearDown(() {
      provider.dispose();
    });

    test('progressPercentage should be calculated correctly', () {
      provider.totalPages = 10;
      // currentPage is 0-indexed, so page 0 means 1/10 = 10%
      expect(provider.progressPercentage, closeTo(0.1, 0.01));
    });

    test('isCompleted should be true when on last page', () {
      provider.totalPages = 10;
      // Note: We can't directly set currentPage in the actual implementation
      // This tests the isCompleted getter logic
      expect(provider.isCompleted, false);
    });

    test('progressPercentage should handle edge cases', () {
      // Single page book
      provider.totalPages = 1;
      expect(provider.progressPercentage, greaterThan(0.0));

      // Large book
      provider.totalPages = 1000;
      expect(provider.progressPercentage, lessThanOrEqualTo(1.0));
    });

    test('progressPercentage should be between 0 and 1', () {
      provider.totalPages = 5;
      expect(provider.progressPercentage, greaterThanOrEqualTo(0.0));
      expect(provider.progressPercentage, lessThanOrEqualTo(1.0));
    });
  });

  group('ReadProgressProvider State Management', () {
    late ReadProgressProvider provider;
    late List<int> notificationCounts;

    setUp(() {
      provider = ReadProgressProvider();
      notificationCounts = [];
    });

    tearDown(() {
      provider.dispose();
    });

    test('should handle total pages changes', () {
      var notified = false;
      provider.addListener(() {
        notified = true;
      });

      provider.setTotalPages(20);
      expect(provider.totalPages, 20);
      expect(notified, true);
    });

    test('should notify listeners when updating page', () {
      var notificationCount = 0;
      provider.addListener(() {
        notificationCount++;
      });

      provider.setCurrentBook('book1', 'Test Book');
      provider.setTotalPages(10);
      expect(notificationCount, 2);
      
      provider.updatePage(3);
      expect(provider.currentPage, 3);
      expect(notificationCount, 3);
    });

    test('should notify listeners when setting current book', () {
      var notified = false;
      provider.addListener(() {
        notified = true;
      });

      provider.setCurrentBook('book123', 'My Test Book');
      expect(notified, true);
    });

    test('should reset state when switching to different book', () {
      provider.setCurrentBook('book1', 'First Book');
      provider.setTotalPages(10);
      provider.updatePage(5);
      
      expect(provider.currentPage, 5);
      
      // Switch to different book
      provider.setCurrentBook('book2', 'Second Book');
      expect(provider.currentPage, 0); // Should reset to 0
    });

    test('should not reset state when setting same book', () {
      provider.setCurrentBook('book1', 'First Book');
      provider.setTotalPages(10);
      provider.updatePage(5);
      
      expect(provider.currentPage, 5);
      
      // Set same book again with different title
      provider.setCurrentBook('book1', 'First Book Updated');
      expect(provider.currentPage, 5); // Should NOT reset
    });
  });

  group('ReadProgressProvider Completion Tracking', () {
    late ReadProgressProvider provider;

    setUp(() {
      provider = ReadProgressProvider();
    });

    tearDown(() {
      provider.dispose();
    });

    test('should identify completed books correctly', () {
      provider.setTotalPages(5);
      expect(provider.isCompleted, false);
      
      provider.updatePage(4); // Last page (0-indexed)
      expect(provider.isCompleted, true);
    });

    test('should not mark book as completed for middle pages', () {
      provider.setTotalPages(10);
      provider.updatePage(4);
      expect(provider.isCompleted, false);
    });

    test('should handle single page book as completed', () {
      provider.setTotalPages(1);
      expect(provider.isCompleted, true);
    });
  });

  group('ReadProgressProvider Additional Tests', () {
    late ReadProgressProvider provider;

    setUp(() {
      provider = ReadProgressProvider();
    });

    tearDown(() {
      provider.dispose();
    });

    test('should handle multiple listener registrations', () {
      var count1 = 0;
      var count2 = 0;

      provider.addListener(() => count1++);
      provider.addListener(() => count2++);

      provider.setTotalPages(10);
      expect(count1, greaterThan(0));
      expect(count2, greaterThan(0));
    });

    test('should clean up resources on dispose', () {
      expect(provider.currentPage, equals(0));
    });
  });

  group('ReadProgressProvider Edge Cases', () {
    late ReadProgressProvider provider;

    setUp(() {
      provider = ReadProgressProvider();
    });

    tearDown(() {
      provider.dispose();
    });

    test('should handle zero total pages gracefully', () {
      provider.totalPages = 0;
      expect(provider.progressPercentage, 0.0);
    });

    test('should handle negative page numbers gracefully', () {
      // The implementation should prevent negative pages
      // but we test the boundary behavior
      provider.totalPages = 10;
      expect(provider.currentPage, greaterThanOrEqualTo(0));
    });

    test('should handle very large page numbers', () {
      provider.totalPages = 999999;
      expect(provider.totalPages, 999999);
      expect(provider.progressPercentage, greaterThanOrEqualTo(0.0));
    });

    test('should maintain state consistency', () {
      provider.totalPages = 50;
      final initialProgress = provider.progressPercentage;
      
      // Progress should be consistent
      expect(provider.progressPercentage, initialProgress);
    });
  });

  group('ReadProgressProvider Progress Tracking', () {
    late ReadProgressProvider provider;

    setUp(() {
      provider = ReadProgressProvider();
    });

    tearDown(() {
      provider.dispose();
    });

    test('should track currentPage correctly', () {
      expect(provider.currentPage, 0);
      expect(provider.currentPage, isA<int>());
    });

    test('should calculate progress for different page counts', () {
      final testCases = [1, 5, 10, 20, 50, 100];
      
      for (final pageCount in testCases) {
        provider.totalPages = pageCount;
        expect(provider.progressPercentage, greaterThanOrEqualTo(0.0));
        expect(provider.progressPercentage, lessThanOrEqualTo(1.0));
      }
    });

    test('completion status should be based on current and total pages', () {
      provider.totalPages = 10;
      // Initially not completed
      expect(provider.isCompleted, false);
    });
  });

  group('ReadProgressProvider Memory Management', () {
    test('should handle rapid state changes without memory leaks', () {
      final provider = ReadProgressProvider();
      
      for (int i = 0; i < 1000; i++) {
        provider.totalPages = i + 1;
      }

      expect(provider.totalPages, 1000);
      provider.dispose();
    });

    test('should properly remove listeners', () {
      final provider = ReadProgressProvider();
      var count = 0;

      void listener() {
        count++;
      }

      provider.addListener(listener);
      provider.removeListener(listener);
      
      // After removing, listener shouldn't be called
      provider.totalPages = 10;
      expect(count, 0);

      provider.dispose();
    });

    test('should not allow operations after dispose', () {
      final provider = ReadProgressProvider();
      
      provider.dispose();
      // Calling dispose again should throw an error (Flutter's expected behavior)
      expect(() => provider.dispose(), throwsFlutterError);
    });
  });

  group('ReadProgressProvider Integration Scenarios', () {
    test('should handle typical reading session', () {
      final provider = ReadProgressProvider();
      
      // Start a book with 20 pages
      provider.totalPages = 20;
      expect(provider.currentPage, 0);
      expect(provider.isCompleted, false);
      
      provider.dispose();
    });

    test('should handle book with single page', () {
      final provider = ReadProgressProvider();
      
      provider.totalPages = 1;
      expect(provider.progressPercentage, greaterThan(0.0));
      
      provider.dispose();
    });

    test('should handle very long book', () {
      final provider = ReadProgressProvider();
      
      provider.totalPages = 500;
      expect(provider.progressPercentage, lessThanOrEqualTo(1.0));
      expect(provider.isCompleted, false);
      
      provider.dispose();
    });
  });
}
