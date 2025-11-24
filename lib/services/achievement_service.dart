import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:reader_app/Network/API/api_service.dart';
import 'package:reader_app/core/achievement_definition.dart';
import 'package:reader_app/models/ModelProvider.dart';

class AchievementService {
  /// Checks user progress and unlocks achievements if criteria are met.
  /// This should be called whenever a book is marked as finished.
  static Future<void> checkAndUnlockAchievements(String userId) async {
    try {
      // 1. Fetch all finished books for the user
      final allProgress = await ApiService.listProgressByUser(userId);
      final finishedBooks = allProgress
          .where((p) => p != null && p.isFinished == true)
          .cast<UserBookProgress>()
          .toList();

      // 2. Fetch already unlocked achievements
      final existingAchievements =
          await ApiService.listAchievementsByUser(userId);
      final unlockedIds = existingAchievements
          .where((a) => a != null)
          .map((a) => a!.name) // We use 'name' to store the achievement ID
          .toSet();

      // 3. Check each definition
      for (final def in achievementDefinitions) {
        if (unlockedIds.contains(def.id)) {
          continue; // Already unlocked
        }

        bool shouldUnlock = false;

        switch (def.id) {
          case 'first_book':
            if (finishedBooks.isNotEmpty) {
              shouldUnlock = true;
            }
            break;

          case 'bookworm':
            if (finishedBooks.length >= def.requiredCount) {
              shouldUnlock = true;
            }
            break;

          case 'fast_reader':
            // Check if 5 books were finished in the last 30 days
            final now = DateTime.now();
            final thirtyDaysAgo = now.subtract(const Duration(days: 30));
            
            int recentCount = 0;
            for (var p in finishedBooks) {
              // updatedAt is TemporalDateTime
              final date = p.updatedAt.getDateTimeInUtc();
              if (date.isAfter(thirtyDaysAgo)) {
                recentCount++;
              }
            }
            
            if (recentCount >= def.requiredCount) {
              shouldUnlock = true;
            }
            break;

          case 'genre_explorer':
            // Complex logic requiring book categories. 
            // Skipping for now or requires fetching all book details.
            break;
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
