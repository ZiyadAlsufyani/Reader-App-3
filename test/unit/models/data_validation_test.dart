import 'package:flutter_test/flutter_test.dart';
import 'package:amplify_core/amplify_core.dart';
import 'package:reader_app/models/ModelProvider.dart';

void main() {
  group('User Model Validation', () {
    test('should create user with required fields', () {
      final user = User(
        id: 'test-id',
        email: 'test@example.com',
        givenName: 'Test User',
        dailyStreak: 5,
        lastActive: TemporalDateTime.now(),
      );

      expect(user.id, 'test-id');
      expect(user.email, 'test@example.com');
      expect(user.givenName, 'Test User');
      expect(user.dailyStreak, 5);
      expect(user.lastActive, isNotNull);
    });

    test('should handle zero daily streak', () {
      final user = User(
        id: 'test-id',
        email: 'test@example.com',
        givenName: 'Test',
        dailyStreak: 0,
        lastActive: TemporalDateTime.now(),
      );

      expect(user.dailyStreak, 0);
    });

    test('should handle large daily streak values', () {
      final user = User(
        id: 'test-id',
        email: 'test@example.com',
        givenName: 'Test',
        dailyStreak: 999,
        lastActive: TemporalDateTime.now(),
      );

      expect(user.dailyStreak, 999);
    });

    test('should handle UTF-8 characters in givenName', () {
      final user = User(
        id: 'test-id',
        email: 'test@example.com',
        givenName: 'محمد أحمد',
        dailyStreak: 0,
        lastActive: TemporalDateTime.now(),
      );

      expect(user.givenName, 'محمد أحمد');
    });

    test('should handle email validation', () {
      final user = User(
        id: 'test-id',
        email: 'user.name+tag@example.co.uk',
        givenName: 'Test',
        dailyStreak: 0,
        lastActive: TemporalDateTime.now(),
      );

      expect(user.email, contains('@'));
      expect(user.email, contains('.'));
    });
  });

  group('Read Model Validation', () {
    test('should create read with required fields', () {
      final read = Read(
        id: 'test-read-id',
        title: 'Test Book',
        thumbnailUrl: 'https://example.com/thumb.jpg',
        authorName: 'Test Author',
      );

      expect(read.id, 'test-read-id');
      expect(read.title, 'Test Book');
      expect(read.thumbnailUrl, 'https://example.com/thumb.jpg');
      expect(read.authorName, 'Test Author');
    });

    test('should handle optional description field', () {
      final readWithDesc = Read(
        id: 'test-id',
        title: 'Test',
        description: 'Test description',
        thumbnailUrl: 'https://example.com/thumb.jpg',
        authorName: 'Author',
      );

      final readWithoutDesc = Read(
        id: 'test-id',
        title: 'Test',
        thumbnailUrl: 'https://example.com/thumb.jpg',
        authorName: 'Author',
      );

      expect(readWithDesc.description, 'Test description');
      expect(readWithoutDesc.description, null);
    });

    test('should handle long titles', () {
      final longTitle = 'A' * 200;
      final read = Read(
        id: 'test-id',
        title: longTitle,
        thumbnailUrl: 'https://example.com/thumb.jpg',
        authorName: 'Author',
      );

      expect(read.title, longTitle);
      expect(read.title.length, 200);
    });

    test('should handle Arabic titles', () {
      final read = Read(
        id: 'test-id',
        title: 'كتاب الاختبار للقراءة',
        description: 'وصف الكتاب بالعربية الفصحى',
        thumbnailUrl: 'https://example.com/thumb.jpg',
        authorName: 'المؤلف',
      );

      expect(read.title, 'كتاب الاختبار للقراءة');
      expect(read.description, 'وصف الكتاب بالعربية الفصحى');
      expect(read.authorName, 'المؤلف');
    });

    test('should handle URLs with query parameters', () {
      final read = Read(
        id: 'test-id',
        title: 'Test',
        thumbnailUrl: 'https://example.com/thumb.jpg?size=large&quality=high',
        authorName: 'Author',
      );

      expect(read.thumbnailUrl, contains('?'));
      expect(read.thumbnailUrl, contains('size=large'));
    });
  });

  group('Slide Model Validation', () {
    test('should create slide with required fields', () {
      final slide = Slide(
        id: 'slide-id',
        slideNumber: 1,
        imageUrl: 'https://example.com/slide1.jpg',
        text: 'Slide content',
      );

      expect(slide.id, 'slide-id');
      expect(slide.slideNumber, 1);
      expect(slide.imageUrl, 'https://example.com/slide1.jpg');
      expect(slide.text, 'Slide content');
    });

    test('should handle slide number boundaries', () {
      final firstSlide = Slide(
        id: 'slide-1',
        slideNumber: 0,
        text: 'First',
      );

      final lastSlide = Slide(
        id: 'slide-2',
        slideNumber: 999,
        text: 'Last',
      );

      expect(firstSlide.slideNumber, 0);
      expect(lastSlide.slideNumber, 999);
    });

    test('should handle empty text', () {
      final slide = Slide(
        id: 'slide-id',
        slideNumber: 1,
        text: '',
      );

      expect(slide.text, '');
    });

    test('should handle long text', () {
      final longText = 'A' * 10000;
      final slide = Slide(
        id: 'slide-id',
        slideNumber: 1,
        text: longText,
      );

      expect(slide.text, longText);
      expect(slide.text.length, 10000);
    });

    test('should handle Arabic text', () {
      final slide = Slide(
        id: 'slide-id',
        slideNumber: 1,
        imageUrl: 'https://example.com/slide.jpg',
        text: 'محتوى الشريحة بالعربية',
      );

      expect(slide.text, 'محتوى الشريحة بالعربية');
    });

    test('should handle optional imageUrl', () {
      final slideWithImage = Slide(
        id: 'slide-1',
        slideNumber: 1,
        text: 'Content',
        imageUrl: 'https://example.com/image.jpg',
      );

      final slideWithoutImage = Slide(
        id: 'slide-2',
        slideNumber: 2,
        text: 'Content',
      );

      expect(slideWithImage.imageUrl, isNotNull);
      expect(slideWithoutImage.imageUrl, null);
    });
  });

  group('UserBookProgress Model Validation', () {
    test('should create progress with required fields', () {
      final progress = UserBookProgress(
        userId: 'user-id',
        bookId: 'book-id',
        lastSlideNumber: 5,
        updatedAt: TemporalDateTime.now(),
      );

      expect(progress.userId, 'user-id');
      expect(progress.bookId, 'book-id');
      expect(progress.lastSlideNumber, 5);
      expect(progress.updatedAt, isNotNull);
    });

    test('should handle zero slide number', () {
      final progress = UserBookProgress(
        userId: 'user-id',
        bookId: 'book-id',
        lastSlideNumber: 0,
        updatedAt: TemporalDateTime.now(),
      );

      expect(progress.lastSlideNumber, 0);
    });

    test('should handle large slide numbers', () {
      final progress = UserBookProgress(
        userId: 'user-id',
        bookId: 'book-id',
        lastSlideNumber: 9999,
        updatedAt: TemporalDateTime.now(),
      );

      expect(progress.lastSlideNumber, 9999);
    });
  });

  group('Achievement Model Validation', () {
    test('should create achievement with required fields', () {
      final achievement = Achievement(
        id: 'achievement-id',
        name: 'First Book',
        description: 'Read your first book',
        unlockedAt: TemporalDateTime.now(),
      );

      expect(achievement.id, 'achievement-id');
      expect(achievement.name, 'First Book');
      expect(achievement.description, 'Read your first book');
      expect(achievement.unlockedAt, isNotNull);
    });

    test('should handle Arabic achievement names', () {
      final achievement = Achievement(
        id: 'achievement-id',
        name: 'إنجاز القراءة',
        description: 'قرأت كتابك الأول',
        unlockedAt: TemporalDateTime.now(),
      );

      expect(achievement.name, 'إنجاز القراءة');
      expect(achievement.description, 'قرأت كتابك الأول');
    });

    test('should handle optional description', () {
      final achievement = Achievement(
        id: 'achievement-id',
        name: 'Test',
        unlockedAt: TemporalDateTime.now(),
      );

      expect(achievement.description, null);
    });
  });

  group('Badge Model Validation', () {
    test('should create badge with required fields', () {
      final badge = Badge(
        id: 'badge-id',
        name: 'Bookworm',
        iconUrl: 'https://example.com/badge.png',
        earnedAt: TemporalDateTime.now(),
      );

      expect(badge.id, 'badge-id');
      expect(badge.name, 'Bookworm');
      expect(badge.iconUrl, 'https://example.com/badge.png');
      expect(badge.earnedAt, isNotNull);
    });

    test('should handle Arabic badge names', () {
      final badge = Badge(
        id: 'badge-id',
        name: 'شارة القراءة',
        earnedAt: TemporalDateTime.now(),
      );

      expect(badge.name, 'شارة القراءة');
    });

    test('should handle optional iconUrl', () {
      final badge = Badge(
        id: 'badge-id',
        name: 'Test Badge',
        earnedAt: TemporalDateTime.now(),
      );

      expect(badge.iconUrl, null);
    });
  });

  group('TemporalDateTime Edge Cases', () {
    test('should handle current timestamp', () {
      final now = TemporalDateTime.now();
      expect(now, isNotNull);
    });

    test('should handle timestamp comparison', () {
      final time1 = TemporalDateTime.now();
      final time2 = TemporalDateTime.now();
      
      // Both should be valid TemporalDateTime objects
      expect(time1, isA<TemporalDateTime>());
      expect(time2, isA<TemporalDateTime>());
    });
  });
}
