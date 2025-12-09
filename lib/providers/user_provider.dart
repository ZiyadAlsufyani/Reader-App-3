import 'package:flutter/material.dart';
import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:reader_app/models/BookCategory.dart';
import 'package:reader_app/services/analytics_service.dart';
import '../models/User.dart';
import '../Network/API/api_service.dart';
import 'package:amplify_auth_cognito/amplify_auth_cognito.dart';

class UserProvider extends ChangeNotifier {
  User? _user;
  bool _isLoading = false;

  User? get user => _user;
  bool get isLoading => _isLoading;

  Future<void> loadUser() async {
    _isLoading = true;
    notifyListeners();

    try {
      // Get the current authenticated user's ID
      final cognitoPlugin =
          Amplify.Auth.getPlugin(AmplifyAuthCognito.pluginKey);
      final currentUser = await cognitoPlugin.getCurrentUser();
      final userId = currentUser.userId;

      // Fetch user data from AppSync
      final userData = await ApiService.getUserById(userId);
      _user = userData;

      if (_user != null) {
        // Check and update daily streak
        await _checkAndUpdateStreak(_user!);

        await AnalyticsService().identifyUser(
          userId,
          email: _user!.email,
          name: _user!.givenName,
        );
      }
    } catch (e) {
      safePrint('Error loading user data: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Checks if the user's daily streak needs to be updated based on lastActive date.
  Future<void> _checkAndUpdateStreak(User user) async {
    try {
      final now = DateTime.now();
      // Convert AWSDateTime to local DateTime for comparison
      final lastActive = user.lastActive.getDateTimeInUtc().toLocal();

      // Check if the last active date is today (ignore time)
      final isSameDay = now.year == lastActive.year &&
          now.month == lastActive.month &&
          now.day == lastActive.day;

      if (isSameDay) {
        return; // Already active today, no streak update needed
      }

      // Check if the last active date was yesterday
      final yesterday = now.subtract(const Duration(days: 1));
      final isYesterday = yesterday.year == lastActive.year &&
          yesterday.month == lastActive.month &&
          yesterday.day == lastActive.day;

      // Increment streak if consecutive day, otherwise reset to 1
      final newStreak = isYesterday ? user.dailyStreak + 1 : 1;

      // Calculate longest streak
      final currentLongest = user.longestStreak ?? 0;
      final newLongestStreak =
          newStreak > currentLongest ? newStreak : currentLongest;

      // Update user with new streak and lastActive time
      final updatedUser = user.copyWith(
        dailyStreak: newStreak,
        longestStreak: newLongestStreak,
        lastActive: TemporalDateTime(now),
      );

      await updateUserData(updatedUser);
      safePrint('Daily streak updated to $newStreak');
    } catch (e) {
      safePrint('Error checking/updating streak: $e');
    }
  }

  Future<void> updateReadingTime(int seconds) async {
    if (_user == null) return;

    try {
      final currentTotal = _user!.totalReadingTime ?? 0;
      final newTotal = currentTotal + seconds;

      // Optimistic update
      final updatedUser = _user!.copyWith(
        totalReadingTime: newTotal,
      );
      _user = updatedUser;
      notifyListeners();

      // Persist to backend
      await ApiService.updateUser(updatedUser);
    } catch (e) {
      safePrint('Error updating reading time: $e');
    }
  }

  Future<void> updateUserData(User updatedUser) async {
    try {
      final updatedUserData = await ApiService.updateUser(updatedUser);
      _user = updatedUserData;
      notifyListeners();
    } catch (e) {
      safePrint('Error updating user data: $e');
      rethrow;
    }
  }

  Future<void> followCategory(BookCategory category) async {
    if (_user == null) return;

    try {
      final updatedUser = await ApiService.followCategory(_user!.id, category);
      if (updatedUser != null) {
        _user = updatedUser;
        notifyListeners();
      }
    } catch (e) {
      safePrint('Error in UserProvider followCategory: $e');
    }
  }

  Future<void> unfollowCategory(BookCategory category) async {
    if (_user == null) return;

    try {
      final updatedUser =
          await ApiService.unfollowCategory(_user!.id, category);
      if (updatedUser != null) {
        _user = updatedUser;
        notifyListeners();
      }
    } catch (e) {
      safePrint('Error in UserProvider unfollowCategory: $e');
    }
  }

  void clearUser() {
    _user = null;
    notifyListeners();
  }
}
