import 'package:flutter_test/flutter_test.dart';
import 'package:reader_app/providers/read_provider.dart';
import 'package:reader_app/models/Read.dart';
import 'package:amplify_core/amplify_core.dart';

void main() {
  group('ReadProvider', () {
    late ReadProvider provider;
    late Read testRead;

    setUp(() {
      provider = ReadProvider();
      testRead = Read(
        id: 'test-read-id',
        title: 'Test Book',
        description: 'Test Description',
        thumbnailUrl: 'https://example.com/thumb.jpg',
        authorName: 'Test Author',
      );
    });

    test('initial state should have null read', () {
      expect(provider.read, null);
    });

    test('setRead should update the read and notify listeners', () {
      var notified = false;
      provider.addListener(() {
        notified = true;
      });

      provider.setRead(testRead);

      expect(provider.read, testRead);
      expect(notified, true);
    });

    test('setRead should replace previous read', () {
      final firstRead = testRead;
      final secondRead = Read(
        id: 'second-read-id',
        title: 'Second Book',
        description: 'Second Description',
        thumbnailUrl: 'https://example.com/thumb2.jpg',
        authorName: 'Test Author',
      );

      provider.setRead(firstRead);
      expect(provider.read, firstRead);

      provider.setRead(secondRead);
      expect(provider.read, secondRead);
      expect(provider.read, isNot(firstRead));
    });

    test('clearRead should set read to null', () {
      provider.setRead(testRead);
      expect(provider.read, testRead);

      provider.clearRead();
      expect(provider.read, null);
    });

    test('clearRead should notify listeners', () {
      var notifyCount = 0;
      provider.addListener(() {
        notifyCount++;
      });

      provider.setRead(testRead);
      provider.clearRead();

      expect(notifyCount, 2); // Once for setRead, once for clearRead
    });

    test('multiple setRead calls should notify listeners each time', () {
      var notifyCount = 0;
      provider.addListener(() {
        notifyCount++;
      });

      provider.setRead(testRead);
      provider.setRead(testRead);
      provider.setRead(testRead);

      expect(notifyCount, 3);
    });

    test('setRead should handle Read with minimal fields', () {
      final minimalRead = Read(
        id: 'minimal-id',
        title: 'Minimal',
        thumbnailUrl: 'https://example.com/thumb.jpg',
        authorName: 'Test Author',
      );

      provider.setRead(minimalRead);
      expect(provider.read, minimalRead);
      expect(provider.read?.description, null);
    });

    test('should handle rapid state changes', () {
      for (int i = 0; i < 100; i++) {
        final read = Read(
          id: 'read-$i',
          title: 'Book $i',
          thumbnailUrl: 'https://example.com/thumb$i.jpg',
          authorName: 'Test Author',
        );
        provider.setRead(read);
      }

      expect(provider.read?.id, 'read-99');
    });
  });

  group('ReadProvider Edge Cases', () {
    late ReadProvider provider;

    setUp(() {
      provider = ReadProvider();
    });

    test('clearRead when already null should not throw', () {
      expect(provider.read, null);
      expect(() => provider.clearRead(), returnsNormally);
      expect(provider.read, null);
    });

    test('multiple clearRead calls should work correctly', () {
      provider.clearRead();
      provider.clearRead();
      provider.clearRead();
      
      expect(provider.read, null);
    });

    test('setRead after clearRead should work', () {
      final read = Read(
        id: 'test-id',
        title: 'Test',
        thumbnailUrl: 'https://example.com/thumb.jpg',
        authorName: 'Test Author',
      );

      provider.setRead(read);
      provider.clearRead();
      provider.setRead(read);

      expect(provider.read, read);
    });

    test('provider should handle UTF-8 characters in read data', () {
      final arabicRead = Read(
        id: 'arabic-id',
        title: 'كتاب الاختبار',
        description: 'وصف الكتاب بالعربية',
        thumbnailUrl: 'https://example.com/thumb.jpg',
        authorName: 'Test Author',
      );

      provider.setRead(arabicRead);
      expect(provider.read?.title, 'كتاب الاختبار');
      expect(provider.read?.description, 'وصف الكتاب بالعربية');
    });
  });
}
