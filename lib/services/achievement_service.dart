import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:reader_app/Network/API/api_service.dart';
import 'package:reader_app/models/achievement_definition.dart';
import 'package:reader_app/core/user_statistics.dart';
import 'package:reader_app/models/ModelProvider.dart';

class AchievementService {
  /// Checks user progress and unlocks achievements if criteria are met.
  /// This should be called whenever a book is marked as finished.
  static Future<void> checkAchievementsWithStats(
      String userId, UserStatistics stats) async {
    try {
      // 1. Fetch already unlocked achievements
      final existingAchievements =
          await ApiService.listAchievementsByUser(userId);
      final unlockedIds = existingAchievements
          .where((a) => a != null)
          .map((a) => a!.name) // We use 'name' to store the achievement ID
          .toSet();

      // 2. Check each definition
      for (final def in achievementDefinitions) {
        if (unlockedIds.contains(def.id)) {
          continue; // Already unlocked
        }

        bool shouldUnlock = false;

        if (def.id == AchievementIds.firstBook) {
          if (stats.totalBooksRead >= def.requiredCount) shouldUnlock = true;
        } else if (def.id == AchievementIds.bookworm) {
          if (stats.totalBooksRead >= def.requiredCount) shouldUnlock = true;
        } else if (def.id == AchievementIds.genreExplorer) {
          if (stats.totalCategoriesRead >= def.requiredCount) {
            shouldUnlock = true;
          }
        } else if (def.id == AchievementIds.streakMaster) {
          if (stats.currentStreak >= def.requiredCount) shouldUnlock = true;
        } else if (def.id == AchievementIds.pageTurner) {
          if (stats.totalPagesRead >= def.requiredCount) shouldUnlock = true;
        } else if (def.id == AchievementIds.timeKeeper) {
          if (stats.totalReadingTimeSeconds >= def.requiredCount) {
            shouldUnlock = true;
          }
        } else if (def.id == AchievementIds.collector) {
          if (stats.totalSavedBooks >= def.requiredCount) shouldUnlock = true;
        }

        if (shouldUnlock) {
          await _unlockAchievement(userId, def);
        }
      }
    } catch (e) {
      safePrint('Error checking achievements: $e');
    }
  }

  static Future<void> _unlockAchievement(
      String userId, AchievementDefinition def) async {
    try {
      // Fetch user to associate with achievement
      final user = await ApiService.getUserById(userId);
      if (user == null) {
        safePrint('User not found, cannot unlock achievement');
        return;
      }

      final achievement = Achievement(
        user: user,
        name: def.id,
        description: def.title, // Storing title as description or vice versa
        unlockedAt: TemporalDateTime.now(),
      );

      await ApiService.createAchievement(achievement);
      safePrint('Unlocked achievement: ${def.title}');

      // Optional: Trigger a local notification or UI feedback here if needed
      // But usually UI updates reactively.
    } catch (e) {
      safePrint('Failed to unlock achievement ${def.id}: $e');
    }
  }
}
