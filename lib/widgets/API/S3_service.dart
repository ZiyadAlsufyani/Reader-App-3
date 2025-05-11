import 'dart:typed_data';
import 'package:flutter/widgets.dart';
import 'package:flutter/material.dart'; // For CircularProgressIndicator
import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:lottie/lottie.dart';
import 'dart:math' as math; // For math.min

/// Downloads media from S3 and returns the appropriate widget (Image or Lottie).
class S3Service {
  /// Downloads media from S3 and returns either an Image or Lottie widget
  /// based on the file extension.
  static Future<Widget> downloadMedia(String key) async {
    try {
      safePrint('Downloading media from S3: $key');

      // Handle empty or null keys
      if (key.isEmpty) {
        safePrint('Empty key provided to downloadMedia');
        return const SizedBox();
      }

      final result = await Amplify.Storage.downloadData(
        path: StoragePath.fromString(key),
      ).result;

      final Uint8List bytes = Uint8List.fromList(result.bytes);
      safePrint('Downloaded ${bytes.length} bytes for $key');

      if (key.toLowerCase().endsWith('.json')) {
        safePrint('Rendering as Lottie animation: $key');
        try {
          return SizedBox(
            width: 300, // Add explicit width
            height: 300, // Add explicit height
            child: Lottie.memory(
              bytes,
              fit: BoxFit.contain,
              repeat: false, // Set to false to play only once
              frameRate: FrameRate.max,
              // Add this to see when the animation actually loads
              onLoaded: (composition) {
                safePrint('Lottie animation loaded successfully: $key');
              },
              errorBuilder: (context, error, stackTrace) {
                safePrint('Lottie error: $error\n$stackTrace');
                return Text('Lottie Error: $error');
              },
            ),
          );
        } catch (lottieError) {
          safePrint('Error creating Lottie widget: $lottieError');
          return Text('Lottie parsing error: $lottieError');
        }
      } else {
        safePrint('Rendering as regular image: $key');
        return Image.memory(
          bytes,
          fit: BoxFit.contain,
          gaplessPlayback: true,
        );
      }
    } on StorageException catch (e) {
      safePrint('S3 Error downloading media: ${e.message}');
      return Text('Failed to load: ${e.message}');
    } catch (e, stack) {
      safePrint('Unexpected error in downloadMedia: $e\n$stack');
      return Text('Error: $e');
    }
  }

  // Keep original method for backward compatibility
  static Future<Image> downloadImage(String key) async {
    try {
      final result = await Amplify.Storage.downloadData(
        path: StoragePath.fromString(key),
      ).result;

      final Uint8List bytes = Uint8List.fromList(result.bytes);

      return Image.memory(
        bytes,
        fit: BoxFit.contain,
        gaplessPlayback: true,
      );
    } on StorageException catch (e) {
      safePrint('Error downloading image: ${e.message}');
      rethrow;
    }
  }
}
