import 'package:reader_app/Network/API/api_service.dart';
import 'package:reader_app/core/user_statistics.dart';
import 'package:reader_app/models/ModelProvider.dart';
import 'package:reader_app/services/analytics_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StatisticsService {
  /// Fetches aggregated statistics for the given user.
  /// Combines data from the Cloud Backend (Amplify) and Local Storage (Analytics).
  static Future<UserStatistics> getUserStatistics(String userId) async {
    try {
      // 1. Fetch Cloud Data (Source of Truth for Books & Streak)
      final user = await ApiService.getUserById(userId);
      final allProgress = await ApiService.listProgressByUser(userId);

      // Calculate finished books from Cloud Data
      final finishedBooksCount =
          allProgress.where((p) => p != null && p.isFinished == true).length;

      // Calculate saved books
      final savedBooksCount =
          allProgress.where((p) => p != null && p.isSaved == true).length;

      // Get Streak from Cloud Data
      final currentStreak = user?.dailyStreak ?? 0;
      final longestStreak = user?.longestStreak ?? 0;
      final totalReadingTime = user?.totalReadingTime ?? 0;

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
      final Map<BookCategory, int> categoryCounts = {};

      // Fetch book details to get categories
      // Fetching individually in parallel
      final futures = bookIds.map((id) => ApiService.getReadById(id));
      final books = await Future.wait(futures);

      for (var book in books) {
        if (book != null && book.category != null) {
          categoryCounts[book.category!] =
              (categoryCounts[book.category!] ?? 0) + 1;
        }
      }

      final totalBooksWithCategory =
          categoryCounts.values.fold(0, (sum, count) => sum + count);

      final List<GenreStat> genreStats = categoryCounts.entries.map((entry) {
        final category = entry.key;
        final count = entry.value;
        final percentage =
            totalBooksWithCategory > 0 ? count / totalBooksWithCategory : 0.0;
        return GenreStat(
            name: _getCategoryNameInArabic(category),
            count: count,
            percentage: percentage);
      }).toList();

      // Sort descending
      genreStats.sort((a, b) => b.count.compareTo(a.count));

      // 2. Fetch Local Data (Source of Truth for Time - for now)
      // Note: Ideally, reading time should also be synced to the Cloud User model.

      return UserStatistics(
        totalBooksRead: finishedBooksCount,
        totalReadingTimeSeconds: totalReadingTime,
        currentStreak: currentStreak,
        longestStreak: longestStreak,
        totalPagesRead: totalPages,
        totalCategoriesRead: categoryCounts.length,
        totalSavedBooks: savedBooksCount,
        genreStats: genreStats,
      );
    } catch (e) {
      print('Error fetching user statistics: $e');
      // Return empty stats on error to prevent UI crash
      return UserStatistics();
    }
  }

  static String _getCategoryNameInArabic(BookCategory category) {
    switch (category) {
      case BookCategory.FICTION:
        return 'الأدب';
      case BookCategory.PERSONAL_GROWTH:
        return 'تطوير الذات';
      case BookCategory.EDUCATION:
        return 'التعليم';
      case BookCategory.HISTORY:
        return 'التاريخ';
      case BookCategory.TECHNOLOGY:
        return 'التقنية';
      case BookCategory.SCIENCE:
        return 'العلوم';
      case BookCategory.ART:
        return 'الفنون';
      case BookCategory.BUSINESS:
        return 'الأعمال';
      case BookCategory.BIOGRAPHY:
        return 'السيرة الذاتية';
      case BookCategory.OTHER:
        return 'أخرى';
    }
  }

  // --- Local Goal Management (SharedPreferences) ---

  static const String _keyReadingGoal = 'reading_goal_minutes';

  /// Returns the user's daily reading goal in minutes. Default is 5.
  static Future<int> getReadingGoal() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_keyReadingGoal) ?? 5;
  }

  /// Saves the user's daily reading goal in minutes.
  static Future<void> saveReadingGoal(int minutes) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_keyReadingGoal, minutes);
  }

  /// Returns the daily reading time in seconds from AnalyticsService
  static Future<int> getDailyReadingTime() async {
    return await AnalyticsService().getDailyReadingTime();
  }
}
