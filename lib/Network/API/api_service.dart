import 'package:amplify_flutter/amplify_flutter.dart';
import '../../models/ModelProvider.dart';
import 'package:amplify_api/amplify_api.dart';
import 'package:amplify_auth_cognito/amplify_auth_cognito.dart';

class ApiService {
  // ------------------------
  // Read (Book) Operations
  // ------------------------

  /// List all reads (books) with optional predicate and limit
  static Future<List<Read?>> listReads({
    QueryPredicate? where,
    int? limit,
  }) async {
    try {
      final request = ModelQueries.list(
        Read.classType,
        where: where,
        limit: limit,
      );
      final response = await Amplify.API.query(request: request).response;
      final reads = response.data?.items;
      if (reads == null) {
        safePrint('Errors: ${response.errors}');
        return const [];
      }
      return reads;
    } on ApiException catch (e) {
      safePrint('Query failed: $e');
      return const [];
    }
  }

  // static Future<Read?> getRead(Read queriedRead) async {
  //   try {
  //     final request = ModelQueries.get(
  //       Read.classType,
  //       queriedRead.modelIdentifier,
  //     );
  //     final response = await Amplify.API.query(request: request).response;
  //     final read = response.data;
  //     if (read == null) {
  //       safePrint('Errors: ${response.errors}');
  //     }
  //     return read;
  //   } on ApiException catch (e) {
  //     safePrint('Query failed: $e');
  //     return null;
  //   }
  // }

  /// Get a single read by passing a readId
  static Future<Read?> getReadById(String readId) async {
    try {
      final request = ModelQueries.get(
        Read.classType,
        ReadModelIdentifier(id: readId),
      );
      final response = await Amplify.API.query(request: request).response;
      final read = response.data;
      if (read == null) {
        safePrint('Errors: ${response.errors}');
      }
      return read;
    } on ApiException catch (e) {
      safePrint('Query failed: $e');
      return null;
    }
  }

  // ------------------------
  // Slide Operations
  // ------------------------

  /// List slides for a given readId
  static Future<List<Slide?>> listSlidesByRead(
    String readId, {
    QueryPredicate? where,
    int? limit,
  }) async {
    final readIdField = QueryField(fieldName: "readId");
    final basePredicate = readIdField.eq(readId);
    final predicate = where != null ? basePredicate.and(where) : basePredicate;
    try {
      final request = ModelQueries.list(
        Slide.classType,
        where: predicate,
        limit: limit,
      );
      final response = await Amplify.API.query(request: request).response;
      final slides = response.data?.items;
      if (slides == null) {
        safePrint('Errors: ${response.errors}');
        return const [];
      }

      // ToDo: Sort slides in the backend side
      // Sort in-place by slideNumber ascending:
      slides.sort((a, b) => 
        (a?.slideNumber ?? 0).compareTo(b?.slideNumber ?? 0)
      );

      return slides;
    } on ApiException catch (e) {
      safePrint('Query failed: $e');
      return const [];
    }
  }

  /// Get a single slide by passing a Slide instance
  static Future<Slide?> getSlide(Slide queriedSlide) async {
    try {
      final request = ModelQueries.get(
        Slide.classType,
        queriedSlide.modelIdentifier,
      );
      final response = await Amplify.API.query(request: request).response;
      final slide = response.data;
      if (slide == null) {
        safePrint('Errors: ${response.errors}');
      }
      return slide;
    } on ApiException catch (e) {
      safePrint('Query failed: $e');
      return null;
    }
  }

  /// Create a new slide
  static Future<Slide> createSlide(Slide slide) async {
    final request = ModelMutations.create(slide);
    final response = await Amplify.API.mutate(request: request).response;
    return response.data!;
  }

  /// Update an existing slide
  static Future<Slide> updateSlide(Slide slide) async {
    final request = ModelMutations.update(slide);
    final response = await Amplify.API.mutate(request: request).response;
    return response.data!;
  }

  /// Delete a slide
  static Future<Slide> deleteSlide(Slide slide) async {
    final request = ModelMutations.delete(slide);
    final response = await Amplify.API.mutate(request: request).response;
    return response.data!;
  }

  // ------------------------
  // User Profile Operations
  // ------------------------

  /// Get a user by their ID
  static Future<User?> getUserById(String userId) async {
    try {
      final request = ModelQueries.get(
        User.classType,
        UserModelIdentifier(
          id: userId,
        ),
      );
      final response = await Amplify.API.query(request: request).response;
      final user = response.data;
      if (user == null) {
        safePrint('Errors: ${response.errors}');
      }
      return user;
    } on ApiException catch (e) {
      safePrint('Query failed: $e');
      return null;
    }
  }

  /// Get a user profile by passing a User instance
  static Future<User?> getUser(User queriedUser) async {
    try {
      final request = ModelQueries.get(
        User.classType,
        queriedUser.modelIdentifier,
      );
      final response = await Amplify.API.query(request: request).response;
      final user = response.data;
      if (user == null) {
        safePrint('Errors: ${response.errors}');
      }
      return user;
    } on ApiException catch (e) {
      safePrint('Query failed: $e');
      return null;
    }
  }

  /// Create a new user profile
  static Future<User> createUser(User user) async {
    final request = ModelMutations.create(user);
    final response = await Amplify.API.mutate(request: request).response;
    return response.data!;
  }

  /// Update a user profile
  static Future<User> updateUser(User user) async {
    final request = ModelMutations.update(user);
    final response = await Amplify.API.mutate(request: request).response;
    return response.data!;
  }

  /// Delete a user profile
  static Future<User> deleteUser(User user) async {
    final request = ModelMutations.delete(user);
    final response = await Amplify.API.mutate(request: request).response;
    return response.data!;
  }

  /// List user book progress entries for a given userId
  static Future<List<UserBookProgress?>> listProgressByUser(
    String userId, {
    QueryPredicate? where,
    int? limit,
  }) async {
    final userIdField = QueryField(fieldName: "userId");
    final basePredicate = userIdField.eq(userId);
    final predicate = where != null ? basePredicate.and(where) : basePredicate;
    try {
      final request = ModelQueries.list(
        UserBookProgress.classType,
        where: predicate,
        limit: limit,
      );
      final response = await Amplify.API.query(request: request).response;
      final progresses = response.data?.items;
      if (progresses == null) {
        safePrint('Errors: ${response.errors}');
        return const [];
      }
      return progresses;
    } on ApiException catch (e) {
      safePrint('Query failed: $e');
      return const [];
    }
  }

  /// Get progress for a specific user and book combination
  static Future<UserBookProgress?> getProgressByUserAndBook(
    String userId,
    String bookId,
  ) async {
    try {
      // Query ALL progress entries for current user (AWS handles owner filtering)
      final request = ModelQueries.list(
        UserBookProgress.classType,
        limit: 100,
      );
      
      final response = await Amplify.API.query(request: request).response;
      final progresses = response.data?.items;
      
      if (progresses != null && progresses.isNotEmpty) {
        final validProgresses = progresses.whereType<UserBookProgress>().toList();
        
        // Filter by specific bookId
        final bookProgresses = validProgresses.where((p) => p.bookId == bookId).toList();
        
        if (bookProgresses.isNotEmpty) {
          // Sort by updatedAt and return the most recent
          bookProgresses.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
          return bookProgresses.first;
        }
      }
      
      return null;
    } on ApiException catch (e) {
      safePrint('Query failed: $e');
      return null;
    }
  }

  /// Create or update progress (upsert)
  static Future<UserBookProgress?> saveProgress(
    UserBookProgress progress,
  ) async {
    try {
      // Get current user and check for existing progress
      final cognitoPlugin = Amplify.Auth.getPlugin(AmplifyAuthCognito.pluginKey);
      final currentUser = await cognitoPlugin.getCurrentUser();
      final userId = currentUser.userId;
      
      // IMPORTANT: Always check for existing progress first
      final existingProgress = await getProgressByUserAndBook(userId, progress.bookId);
      
      if (existingProgress != null) {
        // Update existing progress (this prevents duplicates)
        final updatedProgress = existingProgress.copyWith(
          lastSlideNumber: progress.lastSlideNumber,
          updatedAt: TemporalDateTime.now(),
        );
        final request = ModelMutations.update(updatedProgress);
        final response = await Amplify.API.mutate(request: request).response;
        
        if (response.data != null) {
          return response.data!;
        } else {
          safePrint('Update progress failed: ${response.errors}');
          return null;
        }
      } else {
        // Create new progress entry
        final progressToCreate = progress.copyWith(
          updatedAt: TemporalDateTime.now(),
        );
        
        final request = ModelMutations.create(progressToCreate);
        final response = await Amplify.API.mutate(request: request).response;
        
        if (response.data != null) {
          return response.data!;
        } else {
          safePrint('Create progress failed: ${response.errors}');
          return null;
        }
      }
    } on ApiException catch (e) {
      safePrint('Save progress failed: $e');
      return null;
    } catch (e) {
      safePrint('Save progress error: $e');
      return null;
    }
  }

  /// Delete a progress entry
  static Future<UserBookProgress> deleteProgress(
    UserBookProgress progress,
  ) async {
    final request = ModelMutations.delete(progress);
    final response = await Amplify.API.mutate(request: request).response;
    return response.data!;
  }

  /// DEBUG: Get all progress entries for current user
  static Future<List<UserBookProgress>> getAllUserProgress() async {
    try {
      final request = ModelQueries.list(
        UserBookProgress.classType,
        limit: 100,
      );
      
      final response = await Amplify.API.query(request: request).response;
      final progresses = response.data?.items;
      
      if (progresses != null && progresses.isNotEmpty) {
        return progresses.whereType<UserBookProgress>().toList();
      } else {
        return [];
      }
    } on ApiException catch (e) {
      safePrint('Query failed: $e');
      return [];
    }
  }

  /// Clean up duplicate progress entries (keeps the most recent for each book)
  static Future<void> cleanupDuplicateProgress() async {
    try {
      final allProgress = await getAllUserProgress();
      
      // Group by bookId
      final Map<String, List<UserBookProgress>> progressByBook = {};
      for (final progress in allProgress) {
        progressByBook.putIfAbsent(progress.bookId, () => []).add(progress);
      }
      
      // For each book, keep only the most recent progress entry
      for (final bookId in progressByBook.keys) {
        final bookProgresses = progressByBook[bookId]!;
        if (bookProgresses.length > 1) {
          // Sort by updatedAt, keep the most recent
          bookProgresses.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
          
          // Delete all others (keep index 0 which is the most recent)
          for (int i = 1; i < bookProgresses.length; i++) {
            final toDelete = bookProgresses[i];
            try {
              await deleteProgress(toDelete);
              safePrint('�️ Deleted duplicate progress: ${toDelete.id}');
            } catch (e) {
              safePrint('Failed to delete duplicate: $e');
            }
          }
        }
      }
    } catch (e) {
      safePrint('Cleanup failed: $e');
    }
  }

  /// Get the most recent book progress for a user
  static Future<UserBookProgress?> getLastReadProgress(String userId) async {
    try {
      final userIdField = QueryField(fieldName: "userId");
      final basePredicate = userIdField.eq(userId);

      final request = ModelQueries.list(
        UserBookProgress.classType,
        where: basePredicate,
        // Get the most recent one first
        limit: 1,
      );

      final response = await Amplify.API.query(request: request).response;
      final progresses = response.data?.items;

      if (progresses == null || progresses.isEmpty) {
        return null;
      }

      // Return the most recent progress
      return progresses.first;
    } on ApiException catch (e) {
      safePrint('Query failed: $e');
      return null;
    }
  }

  // ------------------------
  // Achievement Queries & Mutations
  // ------------------------

  /// List achievements for a given userId
  static Future<List<Achievement?>> listAchievementsByUser(
    String userId, {
    QueryPredicate? where,
    int? limit,
  }) async {
    final userIdField = QueryField(fieldName: "userId");
    final basePredicate = userIdField.eq(userId);
    final predicate = where != null ? basePredicate.and(where) : basePredicate;
    try {
      final request = ModelQueries.list(
        Achievement.classType,
        where: predicate,
        limit: limit,
      );
      final response = await Amplify.API.query(request: request).response;
      final achievements = response.data?.items;
      if (achievements == null) {
        safePrint('Errors: ${response.errors}');
        return const [];
      }
      return achievements;
    } on ApiException catch (e) {
      safePrint('Query failed: $e');
      return const [];
    }
  }

  /// Create an achievement
  static Future<Achievement> createAchievement(
    Achievement achievement,
  ) async {
    final request = ModelMutations.create(achievement);
    final response = await Amplify.API.mutate(request: request).response;
    return response.data!;
  }

  /// Delete an achievement
  static Future<Achievement> deleteAchievement(
    Achievement achievement,
  ) async {
    final request = ModelMutations.delete(achievement);
    final response = await Amplify.API.mutate(request: request).response;
    return response.data!;
  }

  // ------------------------
  // Badge Queries & Mutations
  // ------------------------

  /// List badges for a given userId
  static Future<List<Badge?>> listBadgesByUser(
    String userId, {
    QueryPredicate? where,
    int? limit,
  }) async {
    final userIdField = QueryField(fieldName: "userId");
    final basePredicate = userIdField.eq(userId);
    final predicate = where != null ? basePredicate.and(where) : basePredicate;
    try {
      final request = ModelQueries.list(
        Badge.classType,
        where: predicate,
        limit: limit,
      );
      final response = await Amplify.API.query(request: request).response;
      final badges = response.data?.items;
      if (badges == null) {
        safePrint('Errors: ${response.errors}');
        return const [];
      }
      return badges;
    } on ApiException catch (e) {
      safePrint('Query failed: $e');
      return const [];
    }
  }

  /// Create a badge
  static Future<Badge> createBadge(
    Badge badge,
  ) async {
    final request = ModelMutations.create(badge);
    final response = await Amplify.API.mutate(request: request).response;
    return response.data!;
  }

  /// Delete a badge
  static Future<Badge> deleteBadge(
    Badge badge,
  ) async {
    final request = ModelMutations.delete(badge);
    final response = await Amplify.API.mutate(request: request).response;
    return response.data!;
  }
}
