import 'package:mockito/mockito.dart';
import 'package:reader_app/models/ModelProvider.dart';
import 'package:amplify_core/amplify_core.dart' as amplify_core;

// Mock class for testing ApiService dependent code
class MockApiService extends Mock {
  // Mock Read operations
  Future<List<Read?>> listReads({
    dynamic where,
    int? limit,
  }) async {
    return super.noSuchMethod(
      Invocation.method(#listReads, [], {#where: where, #limit: limit}),
      returnValue: Future.value(<Read>[]),
    );
  }

  Future<Read?> getReadById(String readId) async {
    return super.noSuchMethod(
      Invocation.method(#getReadById, [readId]),
      returnValue: Future.value(null),
    );
  }

  // Mock User operations
  Future<User?> getUserById(String userId) async {
    return super.noSuchMethod(
      Invocation.method(#getUserById, [userId]),
      returnValue: Future.value(null),
    );
  }

  Future<User?> getUser(User queriedUser) async {
    return super.noSuchMethod(
      Invocation.method(#getUser, [queriedUser]),
      returnValue: Future.value(null),
    );
  }

  Future<User> createUser(User user) async {
    return super.noSuchMethod(
      Invocation.method(#createUser, [user]),
      returnValue: Future.value(user),
      returnValueForMissingStub: Future.value(user),
    );
  }

  Future<User> updateUser(User user) async {
    return super.noSuchMethod(
      Invocation.method(#updateUser, [user]),
      returnValue: Future.value(user),
      returnValueForMissingStub: Future.value(user),
    );
  }

  // Mock Slide operations
  Future<List<Slide?>> listSlidesByRead(
    String readId, {
    dynamic where,
    int? limit,
  }) async {
    return super.noSuchMethod(
      Invocation.method(#listSlidesByRead, [readId], {#where: where, #limit: limit}),
      returnValue: Future.value(<Slide>[]),
    );
  }

  Future<Slide> createSlide(Slide slide) async {
    return super.noSuchMethod(
      Invocation.method(#createSlide, [slide]),
      returnValue: Future.value(slide),
      returnValueForMissingStub: Future.value(slide),
    );
  }

  // Mock UserBookProgress operations
  Future<UserBookProgress?> getProgressByUserAndBook(
    String userId,
    String bookId,
  ) async {
    return super.noSuchMethod(
      Invocation.method(#getProgressByUserAndBook, [userId, bookId]),
      returnValue: Future.value(null),
    );
  }

  Future<UserBookProgress?> saveProgress(UserBookProgress progress) async {
    return super.noSuchMethod(
      Invocation.method(#saveProgress, [progress]),
      returnValue: Future.value(progress),
    );
  }

  // Mock Achievement operations
  Future<List<Achievement?>> listAchievementsByUser(
    String userId, {
    dynamic where,
    int? limit,
  }) async {
    return super.noSuchMethod(
      Invocation.method(#listAchievementsByUser, [userId], {#where: where, #limit: limit}),
      returnValue: Future.value(<Achievement>[]),
    );
  }

  Future<Achievement> createAchievement(Achievement achievement) async {
    return super.noSuchMethod(
      Invocation.method(#createAchievement, [achievement]),
      returnValue: Future.value(achievement),
      returnValueForMissingStub: Future.value(achievement),
    );
  }

  // Mock Badge operations
  Future<List<Badge?>> listBadgesByUser(
    String userId, {
    dynamic where,
    int? limit,
  }) async {
    return super.noSuchMethod(
      Invocation.method(#listBadgesByUser, [userId], {#where: where, #limit: limit}),
      returnValue: Future.value(<Badge>[]),
    );
  }

  Future<Badge> createBadge(Badge badge) async {
    return super.noSuchMethod(
      Invocation.method(#createBadge, [badge]),
      returnValue: Future.value(badge),
      returnValueForMissingStub: Future.value(badge),
    );
  }
}

// Helper to create mock data objects
class MockDataHelper {
  static User createMockUser({
    String? id,
    String? email,
    String? givenName,
    int dailyStreak = 0,
  }) {
    return User(
      id: id ?? 'test-user-id',
      email: email ?? 'test@example.com',
      givenName: givenName ?? 'Test User',
      dailyStreak: dailyStreak,
      lastActive: amplify_core.TemporalDateTime.now(),
    );
  }

  static Read createMockRead({
    String? id,
    String? title,
    String? description,
    String? thumbnailUrl,
    String? authorName,
  }) {
    return Read(
      id: id ?? 'test-read-id',
      title: title ?? 'Test Book',
      description: description ?? 'Test Description',
      thumbnailUrl: thumbnailUrl ?? 'https://example.com/thumb.jpg',
      authorName: authorName ?? 'Test Author',
    );
  }

  static Slide createMockSlide({
    String? id,
    int slideNumber = 1,
    String? text,
    String? imageUrl,
  }) {
    return Slide(
      id: id ?? 'test-slide-id',
      slideNumber: slideNumber,
      text: text ?? 'Test slide content',
      imageUrl: imageUrl,
    );
  }

  static UserBookProgress createMockProgress({
    String? userId,
    String? bookId,
    int lastSlideNumber = 0,
  }) {
    return UserBookProgress(
      userId: userId ?? 'test-user-id',
      bookId: bookId ?? 'test-book-id',
      lastSlideNumber: lastSlideNumber,
      updatedAt: amplify_core.TemporalDateTime.now(),
    );
  }

  static Achievement createMockAchievement({
    String? id,
    String? name,
    String? description,
  }) {
    return Achievement(
      id: id ?? 'test-achievement-${DateTime.now().millisecondsSinceEpoch}',
      name: name ?? 'Test Achievement',
      description: description ?? 'Achievement description',
      unlockedAt: amplify_core.TemporalDateTime.now(),
    );
  }

  static Badge createMockBadge({
    String? id,
    String? name,
    String? iconUrl,
  }) {
    return Badge(
      id: id ?? 'test-badge-${DateTime.now().millisecondsSinceEpoch}',
      name: name ?? 'Test Badge',
      iconUrl: iconUrl ?? 'https://example.com/badge.png',
      earnedAt: amplify_core.TemporalDateTime.now(),
    );
  }
}
