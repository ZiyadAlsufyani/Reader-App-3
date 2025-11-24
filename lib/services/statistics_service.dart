import 'package:reader_app/Network/API/api_service.dart';
import 'package:reader_app/core/user_statistics.dart';
import 'package:reader_app/services/analytics_service.dart';
import 'package:reader_app/models/ModelProvider.dart';

class StatisticsService {
  /// Fetches aggregated statistics for the given user.
  /// Combines data from the Cloud Backend (Amplify) and Local Storage (Analytics).
  static Future<UserStatistics> getUserStatistics(String userId) async {
    try {
      // 1. Fetch Cloud Data (Source of Truth for Books & Streak)
      final user = await ApiService.getUserById(userId);
      final allProgress = await ApiService.listProgressByUser(userId);
      
      // Calculate finished books from Cloud Data
      final finishedBooksCount = allProgress
          .where((p) => p != null && p.isFinished == true)
          .length;

      // Get Streak from Cloud Data
      final currentStreak = user?.dailyStreak ?? 0;

      // Calculate total pages read and collect book IDs
      int totalPages = 0;
      final Set<String> bookIds = {};
      
      for (var progress in allProgress) {
        if (progress != null) {
           totalPages += progress.lastSlideNumber;
           bookIds.add(progress.bookId);
        }
      }

      // Calculate total categories
      final Set<BookCategory> categories = {};
      
      // Fetch book details to get categories
      // Fetching individually in parallel
      final futures = bookIds.map((id) => ApiService.getReadById(id));
      final books = await Future.wait(futures);
      
      for (var book in books) {
        if (book != null && book.category != null) {
          categories.add(book.category!);
        }
      }

      // 2. Fetch Local Data (Source of Truth for Time - for now)
      // Note: Ideally, reading time should also be synced to the Cloud User model.
      final totalReadingTime = await AnalyticsService().getTotalReadingTime();
      
      return UserStatistics(
        totalBooksRead: finishedBooksCount,
        totalReadingTimeSeconds: totalReadingTime,
        currentStreak: currentStreak,
        totalPagesRead: totalPages,
        totalCategoriesRead: categories.length,
      );
    } catch (e) {
      print('Error fetching user statistics: $e');
      // Return empty stats on error to prevent UI crash
      return UserStatistics();
    }
  }
}
