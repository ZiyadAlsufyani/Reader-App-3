// lib/shared/ImageFetchTypes.dart
import 'dart:typed_data';

/// Represents which size variant of an image we want to work with.
enum SizeHint { medium, full }

/// Contract that any image-fetching service must follow.
abstract class ImageFetcher {
  Future<Uint8List> fetchBytes(String url, {SizeHint? size});
}
