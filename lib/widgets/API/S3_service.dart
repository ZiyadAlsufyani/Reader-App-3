import 'dart:typed_data';
import 'package:flutter/widgets.dart';
import 'package:amplify_flutter/amplify_flutter.dart';

/// Downloads a public PNG from S3 and returns it as an Image widget.
class S3Service {
  static Future<Image> downloadImage(String key) async {
    try {
      // Adjust the path to point at your PNG file in S3
      final result = await Amplify.Storage.downloadData(
        path: StoragePath.fromString(key),
      ).result;

      // The raw bytes of the PNG
      final Uint8List bytes = Uint8List.fromList(result.bytes);

      // Wrap them in an Image.memory
      return Image.memory(
        bytes,
        fit: BoxFit.contain,
        gaplessPlayback: true,
      );
    } on StorageException catch (e) {
      safePrint('Error downloading image: ${e.message}');
      // Rethrow or handle with a placeholder Image
      rethrow;
    }
  }
}
