// import 'package:amplify_flutter/amplify_flutter.dart';
// import '../../models/ModelProvider.dart';
// import 'package:amplify_api/amplify_api.dart';

// class ApiService {
//   // ------------------------
//   // Read (Book) Operations
//   // ------------------------

//   /// List all reads (books) with optional predicate and limit
//   static Future<List<Read?>> listReads({
//     QueryPredicate? where,
//     int? limit,
//   }) async {
//     try {
//       final request = ModelQueries.list(
//         Read.classType,
//         where: where,
//         limit: limit,
//       );
//       final response = await Amplify.API.query(request: request).response;
//       final reads = response.data?.items;
//       if (reads == null) {
//         safePrint('Errors: ${response.errors}');
//         return const [];
//       }
//       return reads;
//     } on ApiException catch (e) {
//       safePrint('Query failed: $e');
//       return const [];
//     }
//   }

//   // static Future<Read?> getRead(Read queriedRead) async {
//   //   try {
//   //     final request = ModelQueries.get(
//   //       Read.classType,
//   //       queriedRead.modelIdentifier,
//   //     );
//   //     final response = await Amplify.API.query(request: request).response;
//   //     final read = response.data;
//   //     if (read == null) {
//   //       safePrint('Errors: ${response.errors}');
//   //     }
//   //     return read;
//   //   } on ApiException catch (e) {
//   //     safePrint('Query failed: $e');
//   //     return null;
//   //   }
//   // }

//   /// Get a single read by passing a readId
//   static Future<Read?> getReadById(String readId) async {
//     try {
//       final request = ModelQueries.get(
//         Read.classType,
//         ReadModelIdentifier(id: readId),
//       );
//       final response = await Amplify.API.query(request: request).response;
//       final read = response.data;
//       if (read == null) {
//         safePrint('Errors: ${response.errors}');
//       }
//       return read;
//     } on ApiException catch (e) {
//       safePrint('Query failed: $e');
//       return null;
//     }
//   }

//   // ------------------------
//   // Slide Operations
//   // ------------------------

//   /// List slides for a given readId
//   static Future<List<Slide?>> listSlidesByRead(
//     String readId, {
//     QueryPredicate? where,
//     int? limit,
//   }) async {
//     final readIdField = QueryField(fieldName: "readId");
//     final basePredicate = readIdField.eq(readId);
//     final predicate = where != null ? basePredicate.and(where) : basePredicate;
//     try {
//       final request = ModelQueries.list(
//         Slide.classType,
//         where: predicate,
//         limit: limit,
//       );
//       final response = await Amplify.API.query(request: request).response;
//       final slides = response.data?.items;
//       if (slides == null) {
//         safePrint('Errors: ${response.errors}');
//         return const [];
//       }

//       // ToDo: Sort slides in the backend side
//       // Sort in-place by slideNumber ascending:
//       slides
//           .sort((a, b) => (a?.slideNumber ?? 0).compareTo(b?.slideNumber ?? 0));

//       return slides;
//     } on ApiException catch (e) {
//       safePrint('Query failed: $e');
//       return const [];
//     }
//   }

//   /// Get a single slide by passing a Slide instance
//   static Future<Slide?> getSlide(Slide queriedSlide) async {
//     try {
//       final request = ModelQueries.get(
//         Slide.classType,
//         queriedSlide.modelIdentifier,
//       );
//       final response = await Amplify.API.query(request: request).response;
//       final slide = response.data;
//       if (slide == null) {
//         safePrint('Errors: ${response.errors}');
//       }
//       return slide;
//     } on ApiException catch (e) {
//       safePrint('Query failed: $e');
//       return null;
//     }
//   }

//   /// Create a new slide
//   static Future<Slide> createSlide(Slide slide) async {
//     final request = ModelMutations.create(slide);
//     final response = await Amplify.API.mutate(request: request).response;
//     return response.data!;
//   }

//   /// Update an existing slide
//   static Future<Slide> updateSlide(Slide slide) async {
//     final request = ModelMutations.update(slide);
//     final response = await Amplify.API.mutate(request: request).response;
//     return response.data!;
//   }

//   /// Delete a slide
//   static Future<Slide> deleteSlide(Slide slide) async {
//     final request = ModelMutations.delete(slide);
//     final response = await Amplify.API.mutate(request: request).response;
//     return response.data!;
//   }

//   // ------------------------
//   // User Profile Operations
//   // ------------------------

//   /// Get a user by their ID
//   static Future<User?> getUserById(String userId) async {
//     try {
//       final request = ModelQueries.get(
//         User.classType,
//         UserModelIdentifier(
//           id: userId,
//         ),
//       );
//       final response = await Amplify.API.query(request: request).response;
//       final user = response.data;
//       if (user == null) {
//         safePrint('Errors: ${response.errors}');
//       }
//       return user;
//     } on ApiException catch (e) {
//       safePrint('Query failed: $e');
//       return null;
//     }
//   }

//   /// Get a user profile by passing a User instance
//   static Future<User?> getUser(User queriedUser) async {
//     try {
//       final request = ModelQueries.get(
//         User.classType,
//         queriedUser.modelIdentifier,
//       );
//       final response = await Amplify.API.query(request: request).response;
//       final user = response.data;
//       if (user == null) {
//         safePrint('Errors: ${response.errors}');
//       }
//       return user;
//     } on ApiException catch (e) {
//       safePrint('Query failed: $e');
//       return null;
//     }
//   }

//   /// Create a new user profile
//   static Future<User> createUser(User user) async {
//     final request = ModelMutations.create(user);
//     final response = await Amplify.API.mutate(request: request).response;
//     return response.data!;
//   }

//   /// Update a user profile
//   static Future<User> updateUser(User user) async {
//     final request = ModelMutations.update(user);
//     final response = await Amplify.API.mutate(request: request).response;
//     return response.data!;
//   }

//   /// Delete a user profile
//   static Future<User> deleteUser(User user) async {
//     final request = ModelMutations.delete(user);
//     final response = await Amplify.API.mutate(request: request).response;
//     return response.data!;
//   }

//   /// List user book progress entries for a given userId
//   static Future<List<UserBookProgress?>> listProgressByUser(
//     String userId, {
//     QueryPredicate? where,
//     int? limit,
//   }) async {
//     final userIdField = QueryField(fieldName: "userId");
//     final basePredicate = userIdField.eq(userId);
//     final predicate = where != null ? basePredicate.and(where) : basePredicate;
//     try {
//       final request = ModelQueries.list(
//         UserBookProgress.classType,
//         where: predicate,
//         limit: limit,
//       );
//       final response = await Amplify.API.query(request: request).response;
//       final progresses = response.data?.items;
//       if (progresses == null) {
//         safePrint('Errors: ${response.errors}');
//         return const [];
//       }
//       return progresses;
//     } on ApiException catch (e) {
//       safePrint('Query failed: $e');
//       return const [];
//     }
//   }

//   /// This function loads the initial progress for a book using the model identifier.
//   static Future<UserBookProgress?> getProgressByUserAndBook(
//     String userId,
//     String bookId,
//   ) async {
//     try {
//       // CORRECTED: Use the actual generated class name from your UserBookProgress.dart file.
//       final identifier = UserBookProgressModelIdentifier(
//         userId: userId,
//         bookId: bookId,
//       );

//       final request = ModelQueries.get(
//         UserBookProgress.classType,
//         identifier,
//       );
//       final response = await Amplify.API.query(request: request).response;
//       return response
//           .data; // This will be the UserBookProgress object or null if not found.
//     } on ApiException catch (e) {
//       safePrint('Get progress query failed: $e');
//       return null;
//     }
//   }

//   /// This function handles both creating and updating progress (an "upsert").
//   static Future<UserBookProgress?> saveProgress(
//       UserBookProgress progress) async {
//     try {
//       // First, reliably fetch the existing progress using our improved function.
//       final existingProgress =
//           await getProgressByUserAndBook(progress.userId, progress.bookId);

//       if (existingProgress != null) {
//         // If the record exists, create an updated version...
//         final updatedProgress = existingProgress.copyWith(
//           lastSlideNumber: progress.lastSlideNumber,
//           updatedAt: TemporalDateTime.now(), // ADD THIS LINE
//         );
//         // ...and send an UPDATE mutation.
//         final request = ModelMutations.update(updatedProgress);
//         final response = await Amplify.API.mutate(request: request).response;

//         if (response.hasErrors) {
//           safePrint('Update progress failed: ${response.errors}');
//           return null;
//         }
//         return response.data;
//       } else {
//         // If the record does NOT exist, send a CREATE mutation.
//         // Make sure to include updatedAt when creating new progress
//         final newProgressWithTimestamp = progress.copyWith(
//           updatedAt: TemporalDateTime.now(),
//         );
//         final request = ModelMutations.create(newProgressWithTimestamp);
//         final response = await Amplify.API.mutate(request: request).response;

//         if (response.hasErrors) {
//           safePrint('Create progress failed: ${response.errors}');
//           return null;
//         }
//         return response.data;
//       }
//     } on ApiException catch (e) {
//       safePrint('Save progress mutation failed: $e');
//       return null;
//     }
//   }

//   /// Mark a book as finished
//   static Future<UserBookProgress?> markBookAsFinished(
//       String userId, String bookId, int lastSlideNumber) async {
//     try {
//       // Get existing progress or create new one
//       final existingProgress = await getProgressByUserAndBook(userId, bookId);

//       if (existingProgress != null) {
//         // Update existing progress to mark as finished
//         final updatedProgress = existingProgress.copyWith(
//           lastSlideNumber: lastSlideNumber,
//           isFinished: true,
//           updatedAt: TemporalDateTime.now(), // ADD THIS LINE
//         );
//         final request = ModelMutations.update(updatedProgress);
//         final response = await Amplify.API.mutate(request: request).response;

//         if (response.hasErrors) {
//           safePrint('Mark as finished failed: ${response.errors}');
//           return null;
//         }
//         return response.data;
//       } else {
//         // Create new progress marked as finished
//         final newProgress = UserBookProgress(
//           userId: userId,
//           bookId: bookId,
//           lastSlideNumber: lastSlideNumber,
//           isFinished: true,
//           updatedAt: TemporalDateTime.now(),
//         );
//         final request = ModelMutations.create(newProgress);
//         final response = await Amplify.API.mutate(request: request).response;

//         if (response.hasErrors) {
//           safePrint('Create finished progress failed: ${response.errors}');
//           return null;
//         }
//         return response.data;
//       }
//     } on ApiException catch (e) {
//       safePrint('Mark book as finished failed: $e');
//       return null;
//     }
//   }

//   /// Toggle save status of a book
//   static Future<UserBookProgress?> toggleBookSaved(
//       String userId, String bookId, bool isSaved,
//       {int? lastSlideNumber}) async {
//     try {
//       // Get existing progress or create new one
//       final existingProgress = await getProgressByUserAndBook(userId, bookId);

//       if (existingProgress != null) {
//         // Update existing progress to toggle saved status
//         final updatedProgress = existingProgress.copyWith(
//           isSaved: isSaved,
//           lastSlideNumber: lastSlideNumber ?? existingProgress.lastSlideNumber,
//           updatedAt: TemporalDateTime.now(), // ADD THIS LINE
//         );
//         final request = ModelMutations.update(updatedProgress);
//         final response = await Amplify.API.mutate(request: request).response;

//         if (response.hasErrors) {
//           safePrint('Toggle saved failed: ${response.errors}');
//           return null;
//         }
//         return response.data;
//       } else {
//         // Create new progress with saved status
//         final newProgress = UserBookProgress(
//           userId: userId,
//           bookId: bookId,
//           lastSlideNumber: lastSlideNumber ?? 0,
//           isSaved: isSaved,
//           updatedAt: TemporalDateTime.now(),
//         );
//         final request = ModelMutations.create(newProgress);
//         final response = await Amplify.API.mutate(request: request).response;

//         if (response.hasErrors) {
//           safePrint('Create saved progress failed: ${response.errors}');
//           return null;
//         }
//         return response.data;
//       }
//     } on ApiException catch (e) {
//       safePrint('Toggle book saved failed: $e');
//       return null;
//     }
//   }

//   /// Delete a progress entry
//   static Future<UserBookProgress> deleteProgress(
//     UserBookProgress progress,
//   ) async {
//     final request = ModelMutations.delete(progress);
//     final response = await Amplify.API.mutate(request: request).response;
//     return response.data!;
//   }

//   /// DEBUG: Get all progress entries for current user
//   static Future<List<UserBookProgress>> getAllUserProgress() async {
//     try {
//       final request = ModelQueries.list(
//         UserBookProgress.classType,
//         limit: 100,
//       );

//       final response = await Amplify.API.query(request: request).response;
//       final progresses = response.data?.items;

//       if (progresses != null && progresses.isNotEmpty) {
//         return progresses.whereType<UserBookProgress>().toList();
//       } else {
//         return [];
//       }
//     } on ApiException catch (e) {
//       safePrint('Query failed: $e');
//       return [];
//     }
//   }

//   /// Get the most recent book progress for a user by sorting on the server.
//   static Future<UserBookProgress?> getLastReadProgress(String userId) async {
//     const graphQLDocument = '''
//       query GetLastProgressByUser(\$userId: ID!) {
//         listUserBookProgressByUser(
//           userId: \$userId, 
//           sortDirection: DESC, 
//           limit: 1
//         ) {
//           items {
//             userId
//             bookId
//             lastSlideNumber
//             updatedAt
//             isSaved
//             isFinished
//             createdAt
//           }
//         }
//       }
//     ''';

//     try {
//       final request = GraphQLRequest<PaginatedResult<UserBookProgress>>(
//         document: graphQLDocument,
//         modelType: const PaginatedModelType(UserBookProgress.classType),
//         variables: <String, dynamic>{
//           'userId': userId,
//         },
//         decodePath: 'listUserBookProgressByUser',
//       );

//       final response = await Amplify.API.query(request: request).response;
//       final paginatedResult = response.data;

//       if (paginatedResult == null || paginatedResult.items.isEmpty) {
//         safePrint('No last read progress found for user.');
//         return null;
//       }

//       // The single item returned is the latest progress.
//       return paginatedResult.items.first;
//     } on ApiException catch (e) {
//       safePrint('Query for last read progress failed: $e');
//       return null;
//     }
//   }

//   // ------------------------
//   // Achievement Queries & Mutations
//   // ------------------------

//   /// List achievements for a given userId
//   static Future<List<Achievement?>> listAchievementsByUser(
//     String userId, {
//     QueryPredicate? where,
//     int? limit,
//   }) async {
//     final userIdField = QueryField(fieldName: "userId");
//     final basePredicate = userIdField.eq(userId);
//     final predicate = where != null ? basePredicate.and(where) : basePredicate;
//     try {
//       final request = ModelQueries.list(
//         Achievement.classType,
//         where: predicate,
//         limit: limit,
//       );
//       final response = await Amplify.API.query(request: request).response;
//       final achievements = response.data?.items;
//       if (achievements == null) {
//         safePrint('Errors: ${response.errors}');
//         return const [];
//       }
//       return achievements;
//     } on ApiException catch (e) {
//       safePrint('Query failed: $e');
//       return const [];
//     }
//   }

//   /// Create an achievement
//   static Future<Achievement> createAchievement(
//     Achievement achievement,
//   ) async {
//     final request = ModelMutations.create(achievement);
//     final response = await Amplify.API.mutate(request: request).response;
//     return response.data!;
//   }

//   /// Delete an achievement
//   static Future<Achievement> deleteAchievement(
//     Achievement achievement,
//   ) async {
//     final request = ModelMutations.delete(achievement);
//     final response = await Amplify.API.mutate(request: request).response;
//     return response.data!;
//   }

//   // ------------------------
//   // Badge Queries & Mutations
//   // ------------------------

//   /// List badges for a given userId
//   static Future<List<Badge?>> listBadgesByUser(
//     String userId, {
//     QueryPredicate? where,
//     int? limit,
//   }) async {
//     final userIdField = QueryField(fieldName: "userId");
//     final basePredicate = userIdField.eq(userId);
//     final predicate = where != null ? basePredicate.and(where) : basePredicate;
//     try {
//       final request = ModelQueries.list(
//         Badge.classType,
//         where: predicate,
//         limit: limit,
//       );
//       final response = await Amplify.API.query(request: request).response;
//       final badges = response.data?.items;
//       if (badges == null) {
//         safePrint('Errors: ${response.errors}');
//         return const [];
//       }
//       return badges;
//     } on ApiException catch (e) {
//       safePrint('Query failed: $e');
//       return const [];
//     }
//   }

//   /// Create a badge
//   static Future<Badge> createBadge(
//     Badge badge,
//   ) async {
//     final request = ModelMutations.create(badge);
//     final response = await Amplify.API.mutate(request: request).response;
//     return response.data!;
//   }

//   /// Delete a badge
//   static Future<Badge> deleteBadge(
//     Badge badge,
//   ) async {
//     final request = ModelMutations.delete(badge);
//     final response = await Amplify.API.mutate(request: request).response;
//     return response.data!;
//   }
// }

import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:amplify_api/amplify_api.dart';
import 'package:reader_app/models/ModelProvider.dart';
import 'package:reader_app/services/achievement_service.dart';

class ApiService {
  // ------------------------
  // Read (Book) Operations
  // ------------------------

  /// [OPTIMIZED] List all reads (books) with optional limit.
  /// Uses a custom GraphQL query to fetch ONLY necessary fields.
  static Future<List<Read?>> listReads({
    QueryPredicate? where,
    int? limit,
  }) async {
    const graphQLDocument = '''
      query ListReadsCustom(\$limit: Int) {
        listReads(limit: \$limit) {
          items {
            id
            title
            authorName
            description
            thumbnailUrl
            createdAt
            updatedAt
          }
        }
      }
    ''';

    try {
      final request = GraphQLRequest<PaginatedResult<Read>>(
        document: graphQLDocument,
        modelType: const PaginatedModelType(Read.classType),
        variables: <String, dynamic>{
          'limit': limit,
        },
        decodePath: 'listReads',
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

  /// Get a single read by passing a readId
  static Future<Read?> getReadById(String readId) async {
    try {
      final request = ModelQueries.get(
        Read.classType,
        ReadModelIdentifier(id: readId),
      );
      final response = await Amplify.API.query(request: request).response;
      return response.data;
    } on ApiException catch (e) {
      safePrint('Query failed: $e');
      return null;
    }
  }

  /// Get books by category using the efficient 'readsByCategory' index
  static Future<List<Read?>> getReadsByCategory(String category) async {
    // This query matches the "readsByCategory" queryField defined schema.graphql
    const graphQLDocument = '''
      query GetReadsByCategory(\$category: String!) {
        readsByCategory(category: \$category) {
          items {
            id
            title
            description
            thumbnailUrl
            authorName
            category
            userId
            createdAt
            updatedAt
          }
        }
      }
    ''';

    try {
      final request = GraphQLRequest<PaginatedResult<Read>>(
        document: graphQLDocument,
        modelType: const PaginatedModelType(Read.classType),
        variables: <String, dynamic>{
          'category': category,
        },
        decodePath: 'readsByCategory',
      );

      final response = await Amplify.API.query(request: request).response;
      final paginatedResult = response.data;

      if (paginatedResult == null) {
        return [];
      }

      return paginatedResult.items;
    } on ApiException catch (e) {
      safePrint('Query by category failed: $e');
      return [];
    }
  }

  // ------------------------
  // Slide Operations
  // ------------------------

  /// [OPTIMIZED] List slides for a given readId
  static Future<List<Slide?>> listSlidesByRead(
    String readId, {
    QueryPredicate? where,
    int? limit,
  }) async {
    // FIX: Changed 'content' to 'text' to match your schema.
    // FIX: Removed 'audioUrl' to prevent validation errors.
    const graphQLDocument = '''
      query ListSlidesByRead(\$readId: ID!, \$limit: Int) {
        listSlides(filter: {readId: {eq: \$readId}}, limit: \$limit) {
          items {
            id
            readId
            slideNumber
            text       
            imageUrl
          }
        }
      }
    ''';

    try {
      final request = GraphQLRequest<PaginatedResult<Slide>>(
        document: graphQLDocument,
        modelType: const PaginatedModelType(Slide.classType),
        variables: <String, dynamic>{
          'readId': readId,
          'limit': limit,
        },
        decodePath: 'listSlides',
      );

      final response = await Amplify.API.query(request: request).response;
      final slides = response.data?.items;

      if (slides == null) {
        safePrint('Errors: ${response.errors}');
        return const [];
      }

      slides.sort(
          (a, b) => (a?.slideNumber ?? 0).compareTo(b?.slideNumber ?? 0));

      return slides;
    } on ApiException catch (e) {
      safePrint('Query failed: $e');
      return const [];
    }
  }

  static Future<Slide?> getSlide(Slide queriedSlide) async {
    try {
      final request = ModelQueries.get(
        Slide.classType,
        queriedSlide.modelIdentifier,
      );
      final response = await Amplify.API.query(request: request).response;
      return response.data;
    } on ApiException catch (e) {
      safePrint('Query failed: $e');
      return null;
    }
  }

  // ------------------------
  // User Profile Operations
  // ------------------------

  static Future<User?> getUserById(String userId) async {
    try {
      final request = ModelQueries.get(
        User.classType,
        UserModelIdentifier(id: userId),
      );
      final response = await Amplify.API.query(request: request).response;
      return response.data;
    } on ApiException catch (e) {
      safePrint('Query failed: $e');
      return null;
    }
  }

  static Future<User> createUser(User user) async {
    final request = ModelMutations.create(user);
    final response = await Amplify.API.mutate(request: request).response;
    return response.data!;
  }

  static Future<User> updateUser(User user) async {
    final request = ModelMutations.update(user);
    final response = await Amplify.API.mutate(request: request).response;
    return response.data!;
  }

  // ------------------------
  // User Book Progress Operations
  // ------------------------

  static Future<List<UserBookProgress?>> listProgressByUser(
    String userId, {
    QueryPredicate? where,
    int? limit,
  }) async {
    final userIdField = QueryField(fieldName: "userId");
    try {
      final request = ModelQueries.list(
        UserBookProgress.classType,
        where: userIdField.eq(userId),
        limit: limit,
      );
      final response = await Amplify.API.query(request: request).response;
      return response.data?.items ?? [];
    } on ApiException catch (e) {
      safePrint('Query failed: $e');
      return const [];
    }
  }

  static Future<UserBookProgress?> getProgressByUserAndBook(
    String userId,
    String bookId,
  ) async {
    try {
      final identifier = UserBookProgressModelIdentifier(
        userId: userId,
        bookId: bookId,
      );
      final request = ModelQueries.get(
        UserBookProgress.classType,
        identifier,
      );
      final response = await Amplify.API.query(request: request).response;
      return response.data;
    } on ApiException catch (e) {
      safePrint('Get progress query failed: $e');
      return null;
    }
  }

  static Future<UserBookProgress?> saveProgress(
      UserBookProgress progress) async {
    try {
      final existingProgress =
          await getProgressByUserAndBook(progress.userId, progress.bookId);

      if (existingProgress != null) {
        final updatedProgress = existingProgress.copyWith(
          lastSlideNumber: progress.lastSlideNumber,
          updatedAt: TemporalDateTime.now(),
        );
        final request = ModelMutations.update(updatedProgress);
        final response = await Amplify.API.mutate(request: request).response;
        return response.data;
      } else {
        final newProgress = progress.copyWith(
          updatedAt: TemporalDateTime.now(),
        );
        final request = ModelMutations.create(newProgress);
        final response = await Amplify.API.mutate(request: request).response;
        return response.data;
      }
    } on ApiException catch (e) {
      safePrint('Save progress mutation failed: $e');
      return null;
    }
  }

  /// Mark a book as finished
  static Future<UserBookProgress?> markBookAsFinished(
      String userId, String bookId, int lastSlideNumber) async {
    try {
      // Get existing progress or create new one
      final existingProgress = await getProgressByUserAndBook(userId, bookId);

      if (existingProgress != null) {
        // Update existing progress to mark as finished
        final updatedProgress = existingProgress.copyWith(
          lastSlideNumber: lastSlideNumber,
          isFinished: true,
          updatedAt: TemporalDateTime.now(), // ADD THIS LINE
        );
        final request = ModelMutations.update(updatedProgress);
        final response = await Amplify.API.mutate(request: request).response;

        if (response.hasErrors) {
          safePrint('Mark as finished failed: ${response.errors}');
          return null;
        }
        return response.data;
      } else {
        // Create new progress marked as finished
        final newProgress = UserBookProgress(
          userId: userId,
          bookId: bookId,
          lastSlideNumber: lastSlideNumber,
          isFinished: true,
          updatedAt: TemporalDateTime.now(),
        );
        final request = ModelMutations.create(newProgress);
        final response = await Amplify.API.mutate(request: request).response;

        if (response.hasErrors) {
          safePrint('Create finished progress failed: ${response.errors}');
          return null;
        }
        return response.data;
      }
    } on ApiException catch (e) {
      safePrint('Mark book as finished failed: $e');
      return null;
    }
  }

  /// Toggle save status of a book
  static Future<UserBookProgress?> toggleBookSaved(
      String userId, String bookId, bool isSaved,
      {int? lastSlideNumber}) async {
    try {
      final existingProgress = await getProgressByUserAndBook(userId, bookId);

      if (existingProgress != null) {
        final updatedProgress = existingProgress.copyWith(
          isSaved: isSaved,
          lastSlideNumber: lastSlideNumber ?? existingProgress.lastSlideNumber,
          updatedAt: TemporalDateTime.now(),
        );
        final request = ModelMutations.update(updatedProgress);
        final response = await Amplify.API.mutate(request: request).response;
        if (response.hasErrors) {
          safePrint('Toggle saved failed: ${response.errors}');
          return null;
        }
        return response.data;
      } else {
        final newProgress = UserBookProgress(
          userId: userId,
          bookId: bookId,
          lastSlideNumber: lastSlideNumber ?? 0,
          isSaved: isSaved,
          updatedAt: TemporalDateTime.now(),
        );
        final request = ModelMutations.create(newProgress);
        final response = await Amplify.API.mutate(request: request).response;
        if (response.hasErrors) {
          safePrint('Create saved progress failed: ${response.errors}');
          return null;
        }
        return response.data;
      }
    } on ApiException catch (e) {
      safePrint('Toggle book saved failed: $e');
      return null;
    }
  }

  /// Mark a book as finished
  static Future<UserBookProgress?> markBookAsFinished(
      String userId, String bookId, int lastSlideNumber) async {
    try {
      final existingProgress = await getProgressByUserAndBook(userId, bookId);

      if (existingProgress != null) {
        final updatedProgress = existingProgress.copyWith(
          lastSlideNumber: lastSlideNumber,
          isFinished: true,
          updatedAt: TemporalDateTime.now(),
        );
        final request = ModelMutations.update(updatedProgress);
        final response = await Amplify.API.mutate(request: request).response;
        return response.data;
      } else {
        final newProgress = UserBookProgress(
          userId: userId,
          bookId: bookId,
          lastSlideNumber: lastSlideNumber,
          isFinished: true,
          updatedAt: TemporalDateTime.now(),
        );
        final request = ModelMutations.create(newProgress);
        final response = await Amplify.API.mutate(request: request).response;
        return response.data;
      }
    } on ApiException catch (e) {
      safePrint('Mark book as finished failed: $e');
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

  /// [OPTIMIZED] Get the most recent book progress for a user.
  static Future<UserBookProgress?> getLastReadProgress(String userId) async {
    const graphQLDocument = '''
      query GetLastProgressByUser(\$userId: ID!) {
        listUserBookProgressByUser(
          userId: \$userId, 
          sortDirection: DESC, 
          limit: 1
        ) {
          items {
            userId
            bookId
            lastSlideNumber
            updatedAt
            isSaved
            isFinished
            createdAt
          }
        }
      }
    ''';

    try {
      final request = GraphQLRequest<PaginatedResult<UserBookProgress>>(
        document: graphQLDocument,
        modelType: const PaginatedModelType(UserBookProgress.classType),
        variables: <String, dynamic>{
          'userId': userId,
        },
        decodePath: 'listUserBookProgressByUser',
      );

      final response = await Amplify.API.query(request: request).response;
      final paginatedResult = response.data;

      if (paginatedResult == null || paginatedResult.items.isEmpty) {
        return null;
      }

      return paginatedResult.items.first;
    } on ApiException catch (e) {
      safePrint('Query for last read progress failed: $e');
      return null;
    }
  }

  // ------------------------
  // Achievement & Badge Operations
  // ------------------------

  static Future<List<Achievement?>> listAchievementsByUser(
    String userId, {
    QueryPredicate? where,
    int? limit,
  }) async {
    final userIdField = QueryField(fieldName: "userId");
    final basePredicate = userIdField.eq(userId);
    final predicate =
        where != null ? basePredicate.and(where) : basePredicate;
    try {
      final request = ModelQueries.list(
        Achievement.classType,
        where: predicate,
        limit: limit,
      );
      final response = await Amplify.API.query(request: request).response;
      return response.data?.items ?? [];
    } on ApiException catch (e) {
      safePrint('Query failed: $e');
      return const [];
    }
  }

  static Future<Achievement> createAchievement(Achievement achievement) async {
    final request = ModelMutations.create(achievement);
    final response = await Amplify.API.mutate(request: request).response;
    return response.data!;
  }

  static Future<Achievement> deleteAchievement(Achievement achievement) async {
    final request = ModelMutations.delete(achievement);
    final response = await Amplify.API.mutate(request: request).response;
    return response.data!;
  }

  static Future<List<Badge?>> listBadgesByUser(
    String userId, {
    QueryPredicate? where,
    int? limit,
  }) async {
    final userIdField = QueryField(fieldName: "userId");
    final basePredicate = userIdField.eq(userId);
    final predicate =
        where != null ? basePredicate.and(where) : basePredicate;
    try {
      final request = ModelQueries.list(
        Badge.classType,
        where: predicate,
        limit: limit,
      );
      final response = await Amplify.API.query(request: request).response;
      return response.data?.items ?? [];
    } on ApiException catch (e) {
      safePrint('Query failed: $e');
      return const [];
    }
  }

  static Future<Badge> createBadge(Badge badge) async {
    final request = ModelMutations.create(badge);
    final response = await Amplify.API.mutate(request: request).response;
    return response.data!;
  }

  static Future<Badge> deleteBadge(Badge badge) async {
    final request = ModelMutations.delete(badge);
    final response = await Amplify.API.mutate(request: request).response;
    return response.data!;
  }
}