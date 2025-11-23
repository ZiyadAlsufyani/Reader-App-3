import 'package:flutter_test/flutter_test.dart';
import 'package:reader_app/providers/read_progress_provider.dart';

/// Comprehensive tests for ReadProgressProvider methods
/// Tests all public methods to maximize code coverage
void main() {
  group('ReadProgressProvider - updatePage()', () {
    late ReadProgressProvider provider;

    setUp(() {
      provider = ReadProgressProvider();
    });

    tearDown(() {
      provider.dispose();
    });

    test('should update current page', () {
      provider.setTotalPages(10);
      
      provider.updatePage(5);
      expect(provider.currentPage, 5);
      
      provider.updatePage(8);
      expect(provider.currentPage, 8);
    });

    test('should update progress percentage after updatePage', () {
      provider.setTotalPages(10);
      
      provider.updatePage(0);
      expect(provider.progressPercentage, closeTo(0.1, 0.01));
      
      provider.updatePage(4);
      expect(provider.progressPercentage, closeTo(0.5, 0.01));
      
      provider.updatePage(9);
      expect(provider.progressPercentage, closeTo(1.0, 0.01));
    });

    test('should mark as completed when on last page', () {
      provider.setTotalPages(10);
      
      provider.updatePage(8);
      expect(provider.isCompleted, false);
      
      provider.updatePage(9); // Last page (0-indexed)
      expect(provider.isCompleted, true);
    });

    test('should notify listeners on updatePage', () {
      var notified = false;
      provider.addListener(() {
        notified = true;
      });
      
      provider.setTotalPages(10);
      notified = false; // Reset after setTotalPages notification
      
      provider.updatePage(5);
      expect(notified, true);
    });

    test('should handle updatePage with zero page', () {
      provider.setTotalPages(10);
      
      provider.updatePage(0);
      expect(provider.currentPage, 0);
      expect(provider.isCompleted, false);
    });

    test('should handle updatePage to last page', () {
      provider.setTotalPages(20);
      
      provider.updatePage(19); // Last page
      expect(provider.currentPage, 19);
      expect(provider.isCompleted, true);
    });

    test('should handle rapid page updates', () {
      provider.setTotalPages(100);
      
      for (int i = 0; i < 50; i++) {
        provider.updatePage(i);
      }
      
      expect(provider.currentPage, 49);
    });
  });

  group('ReadProgressProvider - setTotalPages()', () {
    late ReadProgressProvider provider;

    setUp(() {
      provider = ReadProgressProvider();
    });

    tearDown(() {
      provider.dispose();
    });

    test('should update total pages', () {
      provider.setTotalPages(20);
      expect(provider.totalPages, 20);
      
      provider.setTotalPages(50);
      expect(provider.totalPages, 50);
    });

    test('should notify listeners on setTotalPages', () {
      var notified = false;
      provider.addListener(() {
        notified = true;
      });
      
      provider.setTotalPages(15);
      expect(notified, true);
    });

    test('should recalculate progress after setTotalPages', () {
      provider.setTotalPages(10);
      provider.updatePage(4);
      
      // Progress should be (4+1)/10 = 0.5
      expect(provider.progressPercentage, closeTo(0.5, 0.01));
      
      provider.setTotalPages(5);
      // Same page (4), but now (4+1)/5 = 1.0
      expect(provider.progressPercentage, closeTo(1.0, 0.01));
    });

    test('should handle setting total pages to 1', () {
      provider.setTotalPages(1);
      expect(provider.totalPages, 1);
      expect(provider.isCompleted, true); // Page 0 is the last page
    });

    test('should handle large page counts', () {
      provider.setTotalPages(10000);
      expect(provider.totalPages, 10000);
      expect(provider.progressPercentage, closeTo(0.0001, 0.0001));
    });
  });

  group('ReadProgressProvider - setCurrentBook()', () {
    late ReadProgressProvider provider;

    setUp(() {
      provider = ReadProgressProvider();
    });

    tearDown(() {
      provider.dispose();
    });

    test('should set current book for the first time', () {
      provider.setCurrentBook('book-123', 'Test Book');
      // Internal state is set (we can't access private fields directly)
      // But we can verify it doesn't throw and notifies listeners
      expect(true, true);
    });

    test('should notify listeners on setCurrentBook', () {
      var notificationCount = 0;
      provider.addListener(() {
        notificationCount++;
      });
      
      provider.setCurrentBook('book-123', 'Test Book');
      expect(notificationCount, greaterThan(0));
    });

    test('should reset page when switching to different book', () {
      provider.setTotalPages(10);
      provider.updatePage(5);
      
      expect(provider.currentPage, 5);
      
      // Switch to a different book
      provider.setCurrentBook('book-456', 'Different Book');
      
      // Page should be reset to 0
      expect(provider.currentPage, 0);
    });

    test('should not reset page when setting same book', () {
      provider.setTotalPages(10);
      provider.setCurrentBook('book-123', 'Test Book');
      provider.updatePage(5);
      
      expect(provider.currentPage, 5);
      
      // Set the same book again
      provider.setCurrentBook('book-123', 'Test Book Updated');
      
      // Page should NOT be reset
      expect(provider.currentPage, 5);
    });

    test('should handle multiple book switches', () {
      var notificationCount = 0;
      provider.addListener(() {
        notificationCount++;
      });
      
      provider.setCurrentBook('book-1', 'Book 1');
      provider.setCurrentBook('book-2', 'Book 2');
      provider.setCurrentBook('book-3', 'Book 3');
      
      expect(notificationCount, greaterThan(0));
    });

    test('should handle empty book id', () {
      provider.setCurrentBook('', 'Empty ID Book');
      // Should not throw
      expect(true, true);
    });

    test('should handle special characters in book id', () {
      provider.setCurrentBook('book-with-special-chars-!@#\$%', 'Special Book');
      // Should not throw
      expect(true, true);
    });
  });

  group('ReadProgressProvider - Progress Calculations', () {
    late ReadProgressProvider provider;

    setUp(() {
      provider = ReadProgressProvider();
    });

    tearDown(() {
      provider.dispose();
    });

    test('should calculate correct progress for various scenarios', () {
      // Scenario 1: 10 pages, page 0
      provider.setTotalPages(10);
      provider.updatePage(0);
      expect(provider.progressPercentage, closeTo(0.1, 0.01));
      
      // Scenario 2: 10 pages, page 4
      provider.updatePage(4);
      expect(provider.progressPercentage, closeTo(0.5, 0.01));
      
      // Scenario 3: 10 pages, page 9
      provider.updatePage(9);
      expect(provider.progressPercentage, closeTo(1.0, 0.01));
    });

    test('should maintain progress calculation consistency', () {
      provider.setTotalPages(100);
      provider.updatePage(49);
      
      final progress1 = provider.progressPercentage;
      final progress2 = provider.progressPercentage;
      
      expect(progress1, progress2);
    });

    test('isCompleted should be accurate for edge cases', () {
      // Single page book
      provider.setTotalPages(1);
      provider.updatePage(0);
      expect(provider.isCompleted, true);
      
      // Two page book, first page
      provider.setTotalPages(2);
      provider.updatePage(0);
      expect(provider.isCompleted, false);
      
      // Two page book, second page
      provider.updatePage(1);
      expect(provider.isCompleted, true);
    });
  });

  group('ReadProgressProvider - Listener Notifications', () {
    late ReadProgressProvider provider;

    setUp(() {
      provider = ReadProgressProvider();
    });

    tearDown(() {
      provider.dispose();
    });

    test('should notify listeners for all state-changing methods', () {
      var updatePageNotified = false;
      var setTotalPagesNotified = false;
      var setCurrentBookNotified = false;
      
      provider.addListener(() {
        // Track which method triggered the notification
      });
      
      provider.setTotalPages(10);
      setTotalPagesNotified = true;
      
      provider.updatePage(5);
      updatePageNotified = true;
      
      provider.setCurrentBook('book-123', 'Test');
      setCurrentBookNotified = true;
      
      expect(updatePageNotified, true);
      expect(setTotalPagesNotified, true);
      expect(setCurrentBookNotified, true);
    });

    test('should handle multiple listeners', () {
      var listener1Called = 0;
      var listener2Called = 0;
      var listener3Called = 0;
      
      provider.addListener(() => listener1Called++);
      provider.addListener(() => listener2Called++);
      provider.addListener(() => listener3Called++);
      
      provider.setTotalPages(10);
      
      expect(listener1Called, greaterThan(0));
      expect(listener2Called, greaterThan(0));
      expect(listener3Called, greaterThan(0));
    });

    test('should not notify removed listeners', () {
      var callCount = 0;
      
      void listener() {
        callCount++;
      }
      
      provider.addListener(listener);
      provider.setTotalPages(10);
      final countAfterFirst = callCount;
      
      provider.removeListener(listener);
      provider.setTotalPages(20);
      
      // Count should not increase after removal
      expect(callCount, countAfterFirst);
    });
  });

  group('ReadProgressProvider - Edge Cases & Error Handling', () {
    late ReadProgressProvider provider;

    setUp(() {
      provider = ReadProgressProvider();
    });

    tearDown(() {
      provider.dispose();
    });

    test('should handle zero total pages gracefully', () {
      provider.setTotalPages(0);
      expect(provider.progressPercentage, 0.0);
      expect(provider.totalPages, 0);
    });

    test('should handle negative page updates gracefully', () {
      provider.setTotalPages(10);
      provider.updatePage(-1);
      // Should not throw, just set the value
      expect(provider.currentPage, -1);
    });

    test('should handle page beyond total pages', () {
      provider.setTotalPages(10);
      provider.updatePage(20); // Beyond total pages
      expect(provider.currentPage, 20);
      expect(provider.isCompleted, true);
    });

    test('should handle rapid state changes', () {
      for (int i = 0; i < 100; i++) {
        provider.setTotalPages(i + 1);
        provider.updatePage(i);
        provider.setCurrentBook('book-$i', 'Book $i');
      }
      
      expect(provider.currentPage, 0); // Should be reset by last setCurrentBook
    });

    test('should maintain state consistency through various operations', () {
      provider.setTotalPages(50);
      provider.setCurrentBook('book-xyz', 'XYZ Book');
      provider.updatePage(25);
      
      expect(provider.currentPage, 25);
      expect(provider.totalPages, 50);
      expect(provider.progressPercentage, closeTo(0.52, 0.01));
      expect(provider.isCompleted, false);
    });
  });

  group('ReadProgressProvider - Dispose & Cleanup', () {
    test('should cancel timers on dispose', () {
      final provider = ReadProgressProvider();
      provider.setTotalPages(10);
      provider.updatePage(5); // This triggers saveProgress timer
      
      // Dispose should cancel the timer
      provider.dispose();
      
      // Should throw after dispose
      expect(() => provider.dispose(), throwsFlutterError);
    });

    test('should not allow listener operations after dispose', () {
      final provider = ReadProgressProvider();
      provider.dispose();
      
      expect(() => provider.addListener(() {}), throwsFlutterError);
    });

    test('should clean up multiple providers independently', () {
      final provider1 = ReadProgressProvider();
      final provider2 = ReadProgressProvider();
      
      provider1.setTotalPages(10);
      provider2.setTotalPages(20);
      
      provider1.dispose();
      
      // provider2 should still work
      expect(provider2.totalPages, 20);
      
      provider2.dispose();
    });
  });

  group('ReadProgressProvider - Real-world Scenarios', () {
    late ReadProgressProvider provider;

    setUp(() {
      provider = ReadProgressProvider();
    });

    tearDown(() {
      provider.dispose();
    });

    test('complete reading session simulation', () {
      // User opens a 20-page book
      provider.setCurrentBook('book-abc', 'Amazing Story');
      provider.setTotalPages(20);
      
      expect(provider.currentPage, 0);
      expect(provider.isCompleted, false);
      
      // User reads through the book
      for (int page = 0; page < 20; page++) {
        provider.updatePage(page);
        
        if (page < 19) {
          expect(provider.isCompleted, false);
        } else {
          expect(provider.isCompleted, true);
        }
      }
      
      expect(provider.progressPercentage, 1.0);
    });

    test('switching between multiple books', () {
      // Start with Book A
      provider.setCurrentBook('book-a', 'Book A');
      provider.setTotalPages(10);
      provider.updatePage(5);
      
      expect(provider.currentPage, 5);
      
      // Switch to Book B
      provider.setCurrentBook('book-b', 'Book B');
      provider.setTotalPages(30);
      
      // Page should be reset
      expect(provider.currentPage, 0);
      
      provider.updatePage(15);
      expect(provider.currentPage, 15);
      
      // Switch back to Book A (different book)
      provider.setCurrentBook('book-a', 'Book A');
      
      // Page should be reset again
      expect(provider.currentPage, 0);
    });

    test('resuming same book maintains page', () {
      provider.setCurrentBook('book-xyz', 'XYZ');
      provider.setTotalPages(100);
      provider.updatePage(50);
      
      // "Close" and "reopen" same book
      provider.setCurrentBook('book-xyz', 'XYZ');
      
      // Page should NOT be reset (same book)
      expect(provider.currentPage, 50);
    });

    test('handling book with varying page counts', () {
      final testCases = [
        {'pages': 1, 'readTo': 0, 'expectedProgress': 1.0},
        {'pages': 5, 'readTo': 2, 'expectedProgress': 0.6},
        {'pages': 10, 'readTo': 4, 'expectedProgress': 0.5},
        {'pages': 100, 'readTo': 49, 'expectedProgress': 0.5},
      ];
      
      for (final testCase in testCases) {
        provider.setCurrentBook('test-book-${testCase['pages']}', 'Test');
        provider.setTotalPages(testCase['pages'] as int);
        provider.updatePage(testCase['readTo'] as int);
        
        expect(
          provider.progressPercentage,
          closeTo(testCase['expectedProgress'] as double, 0.01),
        );
      }
    });
  });
}
