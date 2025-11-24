import 'package:flutter/material.dart';
import 'package:reader_app/services/analytics_service.dart';
import 'package:reader_app/Network/API/api_service.dart';
import 'package:reader_app/models/UserBookProgress.dart';
import 'package:reader_app/models/User.dart';
import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:amplify_auth_cognito/amplify_auth_cognito.dart';
import 'dart:async';

class ReadProgressProvider extends ChangeNotifier {
  int _currentPage = 0;
  int totalPages = 1;
  String? _currentBookId;
  String? _currentBookTitle;
  bool _hasCompleted = false;

  // Caching and debouncing
  User? _cachedUser;
  Timer? _saveTimer;
  static const Duration _saveDelay = Duration(milliseconds: 500);

  int get currentPage => _currentPage;
  double get progressPercentage =>
      totalPages > 0 ? (_currentPage + 1) / totalPages : 0;
  bool get isCompleted => _currentPage >= totalPages - 1;

  @override
  void dispose() {
    _saveTimer?.cancel();
    super.dispose();
  }

  Future<void> loadProgress() async {
    // Only load if we have a current book
    if (_currentBookId == null) {
      _currentPage = 0;
      notifyListeners();
      return;
    }

    try {
      // Get the current authenticated user
      final cognitoPlugin =
          Amplify.Auth.getPlugin(AmplifyAuthCognito.pluginKey);
      final currentUser = await cognitoPlugin.getCurrentUser();
      final userId = currentUser.userId;

      // Use the efficient direct query method
      final bookProgress =
          await ApiService.getProgressByUserAndBook(userId, _currentBookId!);

      if (bookProgress != null) {
        // Resume from the saved page
        _currentPage = bookProgress.lastSlideNumber;
      } else {
        // No saved progress, start from the beginning
        _currentPage = 0;
      }
    } catch (e) {
      safePrint('Error loading progress: $e');
      // If loading fails, start from the beginning
      _currentPage = 0;
    }

    notifyListeners();
  }

  Future<void> _saveProgressImmediate() async {
    // Only save if we have a current book
    if (_currentBookId == null) {
      return;
    }

    try {
      // Cache user profile to avoid repeated API calls
      if (_cachedUser == null) {
        final cognitoPlugin =
            Amplify.Auth.getPlugin(AmplifyAuthCognito.pluginKey);
        final currentUser = await cognitoPlugin.getCurrentUser();
        final userId = currentUser.userId;
        _cachedUser = await ApiService.getUserById(userId);

        // If we still don't have a user, create one
        if (_cachedUser == null) {
          safePrint('⚠️ User not found in database');
          return;
        }
      }

      // Create UserBookProgress object with cached user
      final progress = UserBookProgress(
        userId: _cachedUser!.id,
        user: _cachedUser,
        bookId: _currentBookId!,
        lastSlideNumber: _currentPage,
        updatedAt: TemporalDateTime.now(),
      );

      // Save progress using ApiService
      final result = await ApiService.saveProgress(progress);
      if (result == null) {
        safePrint('Failed to save progress for book $_currentBookId');
      }
    } catch (e) {
      // Clear cache on error and don't rethrow
      _cachedUser = null;
    }
  }

  void saveProgress() {
    // Cancel any pending save operation
    _saveTimer?.cancel();

    // Schedule a new save operation with debouncing
    _saveTimer = Timer(_saveDelay, () {
      _saveProgressImmediate();
    });
  }

  /// Force immediate save (used when disposing)
  Future<void> saveProgressImmediate() async {
    _saveTimer?.cancel();
    await _saveProgressImmediate();
  }

  void updatePage(int page) {
    _currentPage = page;

    // Check if book is completed and track it
    if (!_hasCompleted &&
        isCompleted &&
        _currentBookId != null &&
        _currentBookTitle != null) {
      _hasCompleted = true;
      // Calculate total reading time (simplified - in a real app you'd track this more precisely)
      final totalReadingTime =
          (totalPages * 30); // Assume 30 seconds per page average
      AnalyticsService().trackBookCompleted(
          _currentBookId!, _currentBookTitle!, totalReadingTime);
    }

    saveProgress();
    notifyListeners();
  }

  void setTotalPages(int count) {
    totalPages = count;
    notifyListeners();
  }

  void setCurrentBook(String bookId, String bookTitle) {
    // Only reset state if this is actually a different book
    if (_currentBookId != bookId) {
      _currentBookId = bookId;
      _currentBookTitle = bookTitle;
      _hasCompleted = false;

      // Reset page to 0 when switching books to avoid cross-contamination
      _currentPage = 0;

      // Clear cached user when switching books (different auth context might apply)
      _cachedUser = null;
    } else {
      // Same book, just update title if needed
      _currentBookTitle = bookTitle;
    }

    notifyListeners();
  }
}
