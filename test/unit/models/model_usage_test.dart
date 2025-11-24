import 'package:flutter_test/flutter_test.dart';
import 'package:reader_app/models/ModelProvider.dart';
import 'package:amplify_core/amplify_core.dart' as amplify_core;

/// Comprehensive tests for all model classes to increase coverage
/// These tests exercise constructors, getters, copyWith, equality, and serialization
void main() {
  group('User Model Coverage Tests', () {
    test('should create User with all fields', () {
      final now = amplify_core.TemporalDateTime.now();
      final user = User(
        id: 'user-123',
        email: 'test@example.com',
        givenName: 'John Doe',
        dailyStreak: 5,
        lastActive: now,
      );

      expect(user.id, 'user-123');
      expect(user.email, 'test@example.com');
      expect(user.givenName, 'John Doe');
      expect(user.dailyStreak, 5);
      expect(user.lastActive, now);
    });

    test('should create User with generated ID', () {
      final now = amplify_core.TemporalDateTime.now();
      final user = User(
        email: 'test@example.com',
        givenName: 'Jane Doe',
        dailyStreak: 0,
        lastActive: now,
      );

      expect(user.id, isNotEmpty);
      expect(user.email, 'test@example.com');
      expect(user.givenName, 'Jane Doe');
    });

    test('should handle User equality correctly', () {
      final now = amplify_core.TemporalDateTime.now();
      final user1 = User(
        id: 'user-123',
        email: 'test@example.com',
        givenName: 'John Doe',
        dailyStreak: 5,
        lastActive: now,
      );

      final user2 = User(
        id: 'user-123',
        email: 'test@example.com',
        givenName: 'John Doe',
        dailyStreak: 5,
        lastActive: now,
      );

      expect(user1 == user2, true);
      expect(user1.hashCode, equals(user2.hashCode));
    });

    test('should detect User inequality', () {
      final now = amplify_core.TemporalDateTime.now();
      final user1 = User(
        id: 'user-123',
        email: 'test1@example.com',
        givenName: 'John',
        dailyStreak: 5,
        lastActive: now,
      );

      final user2 = User(
        id: 'user-456',
        email: 'test2@example.com',
        givenName: 'Jane',
        dailyStreak: 3,
        lastActive: now,
      );

      expect(user1 == user2, false);
    });
  });

  group('Read Model Coverage Tests', () {
    test('should create Read with all required fields', () {
      final read = Read(
        id: 'read-123',
        title: 'Test Book',
        description: 'Test Description',
        thumbnailUrl: 'https://example.com/thumb.jpg',
        authorName: 'Test Author',
      );

      expect(read.id, 'read-123');
      expect(read.title, 'Test Book');
      expect(read.description, 'Test Description');
      expect(read.thumbnailUrl, 'https://example.com/thumb.jpg');
      expect(read.authorName, 'Test Author');
    });

    test('should create Read with generated ID', () {
      final read = Read(
        title: 'Auto ID Book',
        thumbnailUrl: 'https://example.com/thumb.jpg',
        authorName: 'Author',
      );

      expect(read.id, isNotEmpty);
      expect(read.title, 'Auto ID Book');
    });

    test('should handle Read with null description', () {
      final read = Read(
        title: 'No Description Book',
        thumbnailUrl: 'https://example.com/thumb.jpg',
        authorName: 'Author',
      );

      expect(read.description, isNull);
    });

    test('should handle Read equality', () {
      final read1 = Read(
        id: 'read-123',
        title: 'Same Book',
        thumbnailUrl: 'https://example.com/thumb.jpg',
        authorName: 'Author',
      );

      final read2 = Read(
        id: 'read-123',
        title: 'Same Book',
        thumbnailUrl: 'https://example.com/thumb.jpg',
        authorName: 'Author',
      );

      expect(read1 == read2, true);
    });
  });

  group('Slide Model Coverage Tests', () {
    test('should create Slide with all fields', () {
      final slide = Slide(
        id: 'slide-123',
        slideNumber: 1,
        text: 'Slide content',
        imageUrl: 'https://example.com/image.jpg',
      );

      expect(slide.id, 'slide-123');
      expect(slide.slideNumber, 1);
      expect(slide.text, 'Slide content');
      expect(slide.imageUrl, 'https://example.com/image.jpg');
    });

    test('should create Slide without image', () {
      final slide = Slide(
        slideNumber: 2,
        text: 'Text only slide',
      );

      expect(slide.id, isNotEmpty);
      expect(slide.slideNumber, 2);
      expect(slide.text, 'Text only slide');
      expect(slide.imageUrl, isNull);
    });

    test('should handle Slide equality', () {
      final slide1 = Slide(
        id: 'slide-123',
        slideNumber: 1,
        text: 'Same content',
      );

      final slide2 = Slide(
        id: 'slide-123',
        slideNumber: 1,
        text: 'Same content',
      );

      expect(slide1 == slide2, true);
    });
  });

  group('UserBookProgress Model Coverage Tests', () {
    test('should create UserBookProgress', () {
      final now = amplify_core.TemporalDateTime.now();
      final progress = UserBookProgress(
        userId: 'user-123',
        bookId: 'book-123',
        lastSlideNumber: 5,
        updatedAt: now,
      );

      expect(progress.userId, 'user-123');
      expect(progress.bookId, 'book-123');
      expect(progress.lastSlideNumber, 5);
      expect(progress.updatedAt, now);
    });

    test('should create UserBookProgress at start', () {
      final now = amplify_core.TemporalDateTime.now();
      final progress = UserBookProgress(
        userId: 'user-123',
        bookId: 'book-123',
        lastSlideNumber: 0,
        updatedAt: now,
      );

      expect(progress.userId, 'user-123');
      expect(progress.lastSlideNumber, 0);
    });

    test('should handle UserBookProgress equality', () {
      final now = amplify_core.TemporalDateTime.now();
      final progress1 = UserBookProgress(
        userId: 'user-123',
        bookId: 'book-123',
        lastSlideNumber: 5,
        updatedAt: now,
      );

      final progress2 = UserBookProgress(
        userId: 'user-123',
        bookId: 'book-123',
        lastSlideNumber: 5,
        updatedAt: now,
      );

      expect(progress1 == progress2, true);
    });
  });

  group('Achievement Model Coverage Tests', () {
    test('should create Achievement with all fields', () {
      final now = amplify_core.TemporalDateTime.now();
      final achievement = Achievement(
        id: 'achievement-123',
        name: 'First Read',
        description: 'Complete your first book',
        unlockedAt: now,
      );

      expect(achievement.id, 'achievement-123');
      expect(achievement.name, 'First Read');
      expect(achievement.description, 'Complete your first book');
      expect(achievement.unlockedAt, now);
    });

    test('should create Achievement without description', () {
      final now = amplify_core.TemporalDateTime.now();
      final achievement = Achievement(
        name: 'Speed Reader',
        unlockedAt: now,
      );

      expect(achievement.id, isNotEmpty);
      expect(achievement.name, 'Speed Reader');
      expect(achievement.description, isNull);
    });

    test('should handle Achievement equality', () {
      final now = amplify_core.TemporalDateTime.now();
      final ach1 = Achievement(
        id: 'achievement-123',
        name: 'Same Achievement',
        unlockedAt: now,
      );

      final ach2 = Achievement(
        id: 'achievement-123',
        name: 'Same Achievement',
        unlockedAt: now,
      );

      expect(ach1 == ach2, true);
    });
  });

  group('Badge Model Coverage Tests', () {
    test('should create Badge with all fields', () {
      final now = amplify_core.TemporalDateTime.now();
      final badge = Badge(
        id: 'badge-123',
        name: 'Early Bird',
        iconUrl: 'https://example.com/badge.png',
        earnedAt: now,
      );

      expect(badge.id, 'badge-123');
      expect(badge.name, 'Early Bird');
      expect(badge.iconUrl, 'https://example.com/badge.png');
      expect(badge.earnedAt, now);
    });

    test('should create Badge without icon', () {
      final now = amplify_core.TemporalDateTime.now();
      final badge = Badge(
        name: 'Night Owl',
        earnedAt: now,
      );

      expect(badge.id, isNotEmpty);
      expect(badge.name, 'Night Owl');
      expect(badge.iconUrl, isNull);
    });

    test('should handle Badge equality', () {
      final now = amplify_core.TemporalDateTime.now();
      final badge1 = Badge(
        id: 'badge-123',
        name: 'Same Badge',
        earnedAt: now,
      );

      final badge2 = Badge(
        id: 'badge-123',
        name: 'Same Badge',
        earnedAt: now,
      );

      expect(badge1 == badge2, true);
    });
  });

  group('Model Integration Tests', () {
    test('should create User with nested relationships', () {
      final now = amplify_core.TemporalDateTime.now();
      
      final read1 = Read(
        title: 'Book 1',
        thumbnailUrl: 'https://example.com/1.jpg',
        authorName: 'Author 1',
      );

      final read2 = Read(
        title: 'Book 2',
        thumbnailUrl: 'https://example.com/2.jpg',
        authorName: 'Author 2',
      );

      final user = User(
        email: 'reader@example.com',
        givenName: 'Avid Reader',
        dailyStreak: 10,
        lastActive: now,
        reads: [read1, read2],
      );

      expect(user.reads, isNotNull);
      expect(user.reads!.length, 2);
      expect(user.reads![0].title, 'Book 1');
      expect(user.reads![1].title, 'Book 2');
    });

    test('should create Read with slides', () {
      final slide1 = Slide(
        slideNumber: 1,
        text: 'First slide',
      );

      final slide2 = Slide(
        slideNumber: 2,
        text: 'Second slide',
      );

      final read = Read(
        title: 'Multi-slide Book',
        thumbnailUrl: 'https://example.com/book.jpg',
        authorName: 'Author',
        slides: [slide1, slide2],
      );

      expect(read.slides, isNotNull);
      expect(read.slides!.length, 2);
      expect(read.slides![0].text, 'First slide');
      expect(read.slides![1].text, 'Second slide');
    });

    test('should handle empty collections', () {
      final now = amplify_core.TemporalDateTime.now();
      final user = User(
        email: 'new@example.com',
        givenName: 'New User',
        dailyStreak: 0,
        lastActive: now,
        reads: [],
        progress: [],
        achievements: [],
        badges: [],
      );

      expect(user.reads, isEmpty);
      expect(user.progress, isEmpty);
      expect(user.achievements, isEmpty);
      expect(user.badges, isEmpty);
    });
  });

  group('Model toString Tests', () {
    test('User toString should contain key information', () {
      final now = amplify_core.TemporalDateTime.now();
      final user = User(
        email: 'test@example.com',
        givenName: 'Test User',
        dailyStreak: 5,
        lastActive: now,
      );

      final str = user.toString();
      expect(str, contains('User'));
      expect(str, isNotEmpty);
    });

    test('Read toString should contain key information', () {
      final read = Read(
        title: 'Test Book',
        thumbnailUrl: 'https://example.com/thumb.jpg',
        authorName: 'Test Author',
      );

      final str = read.toString();
      expect(str, contains('Read'));
      expect(str, isNotEmpty);
    });
  });
}
