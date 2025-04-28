import 'package:amplify_flutter/amplify_flutter.dart';
import '../../models/ModelProvider.dart';
import 'package:amplify_api/amplify_api.dart';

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

  /// Get a single read by passing a Read instance
  static Future<Read?> getRead(Read queriedRead) async {
    try {
      final request = ModelQueries.get(
        Read.classType,
        queriedRead.modelIdentifier,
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
    final basePredicate = Slide.READ.eq(readId);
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

  // ------------------------
  // User Profile Operations
  // ------------------------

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

  /// List user book progress entries for a given userId
  static Future<List<UserBookProgress?>> listProgressByUser(
    String userId, {
    QueryPredicate? where,
    int? limit,
  }) async {
    final basePredicate = UserBookProgress.USER.eq(userId);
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

  /// List achievements for a given userId
  static Future<List<Achievement?>> listAchievementsByUser(
    String userId, {
    QueryPredicate? where,
    int? limit,
  }) async {
    final basePredicate = Achievement.USER.eq(userId);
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

  /// List badges for a given userId
  static Future<List<Badge?>> listBadgesByUser(
    String userId, {
    QueryPredicate? where,
    int? limit,
  }) async {
    final basePredicate = Badge.USER.eq(userId);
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

  // ------------------------
  // Mutation methods remain unchanged
  // ------------------------

  static Future<Read> createRead(Read read) async {
    final request = ModelMutations.create(read);
    final response = await Amplify.API.mutate(request: request).response;
    return response.data!;
  }

  static Future<Read> updateRead(Read read) async {
    final request = ModelMutations.update(read);
    final response = await Amplify.API.mutate(request: request).response;
    return response.data!;
  }

  static Future<Read> deleteRead(Read read) async {
    final request = ModelMutations.delete(read);
    final response = await Amplify.API.mutate(request: request).response;
    return response.data!;
  }

  // (Other mutation methods for Slide, User, Progress, Achievement, Badge follow the same pattern...)
}
