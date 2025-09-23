// import 'dart:typed_data';
// import 'package:flutter/widgets.dart';
// import 'package:flutter/material.dart'; // For CircularProgressIndicator
// import 'package:amplify_flutter/amplify_flutter.dart';
// import 'package:lottie/lottie.dart';

// /// Downloads media from S3 and returns the appropriate widget (Image or Lottie).
// class S3Service {
//   /// Downloads media from S3 and returns either an Image or Lottie widget
//   /// based on the file extension.
//   static Future<Widget> downloadMedia(String key) async {
//     try {
//       safePrint('Downloading media from S3: $key');

//       // Handle empty or null keys
//       if (key.isEmpty) {
//         safePrint('Empty key provided to downloadMedia');
//         return const SizedBox();
//       }

//       final result = await Amplify.Storage.downloadData(
//         path: StoragePath.fromString(key),
//       ).result;

//       final Uint8List bytes = Uint8List.fromList(result.bytes);
//       safePrint('Downloaded ${bytes.length} bytes for $key');

//       if (key.toLowerCase().endsWith('.json')) {
//         safePrint('Rendering as Lottie animation: $key');
//         try {
//           return SizedBox(
//             width: 300, // Add explicit width
//             height: 300, // Add explicit height
//             child: Lottie.memory(
//               bytes,
//               fit: BoxFit.contain,
//               repeat: false, // Set to false to play only once
//               frameRate: FrameRate.max,
//               // Add this to see when the animation actually loads
//               onLoaded: (composition) {
//                 safePrint('Lottie animation loaded successfully: $key');
//               },
//               errorBuilder: (context, error, stackTrace) {
//                 safePrint('Lottie error: $error\n$stackTrace');
//                 return Text('Lottie Error: $error');
//               },
//             ),
//           );
//         } catch (lottieError) {
//           safePrint('Error creating Lottie widget: $lottieError');
//           return Text('Lottie parsing error: $lottieError');
//         }
//       } else {
//         safePrint('Rendering as regular image: $key');
//         return Image.memory(
//           bytes,
//           fit: BoxFit.contain,
//           gaplessPlayback: true,
//         );
//       }
//     } on StorageException catch (e) {
//       safePrint('S3 Error downloading media: ${e.message}');
//       return Text('Failed to load: ${e.message}');
//     } catch (e, stack) {
//       safePrint('Unexpected error in downloadMedia: $e\n$stack');
//       return Text('Error: $e');
//     }
//   }
// }
// lib/Network/API/s3_service.dart
import 'dart:typed_data';
import 'package:flutter/widgets.dart';
import 'package:flutter/material.dart' show BoxFit, SizedBox, Text;
import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:lottie/lottie.dart';
import 'package:reader_app/Network/cache/Slidshow_Cashing.dart';
import 'package:reader_app/widgets/common/ImageFetchTypes.dart';

// Shared types (SizeHint, ImageFetcher)

/// Maps the original S3 key to a sized variant (adjust to your backend/CDN).
typedef VariantMapper = String Function(String key, SizeHint size);

class S3Service {
  S3Service({VariantMapper? mapper}) : _mapper = mapper ?? _defaultMapper;
  final VariantMapper _mapper;

  // Default mapping: foo.jpg -> foo_m.jpg when requesting medium
  static String _defaultMapper(String key, SizeHint size) {
    if (size == SizeHint.medium) {
      return key.replaceFirstMapped(
        RegExp(r'(\.[A-Za-z0-9]+)$'),
        (m) => '_m${m[1]}',
      );
    }
    return key; // full = original
  }

  // -------------------- DATA LAYER (preferred in new code) --------------------

  /// Download object bytes from S3 (NO Widgets).
  Future<Uint8List> downloadBytes(String key, {SizeHint size = SizeHint.full}) async {
    final mapped = _mapper(key, size);
    final res = await Amplify.Storage
        .downloadData(path: StoragePath.fromString(mapped))
        .result;
    return Uint8List.fromList(res.bytes);
  }

  /// Convenience for UI that wants an ImageProvider (still UI-agnostic).
  Future<ImageProvider> imageProvider(String key, {SizeHint size = SizeHint.full}) async {
    final bytes = await downloadBytes(key, size: size);
    return MemoryImage(bytes);
  }

  // -------------------- LEGACY WIDGET API (avoid in new code) --------------------

  @Deprecated('Use downloadBytes()/imageProvider() and build widgets in UI.')
  static Future<Widget> downloadMedia(String key) async {
    try {
      if (key.isEmpty) return const SizedBox();
      final s3 = S3Service();
      final data = await s3.downloadBytes(key);
      final isLottie = key.toLowerCase().endsWith('.json');
      if (isLottie) {
        return SizedBox(
          width: 300,
          height: 300,
          child: Lottie.memory(
            data,
            fit: BoxFit.contain,
            repeat: false,
            frameRate: FrameRate.max,
          ),
        );
      }
      return Image.memory(data, fit: BoxFit.contain, gaplessPlayback: true);
    } catch (e) {
      return Text('Failed to load: $e');
    }
  }
}

/// Adapter used by the caching layer (SlideshowCaching) to fetch bytes from S3.
class S3ImageFetcher implements ImageFetcher {
  S3ImageFetcher({S3Service? s3}) : _s3 = s3 ?? S3Service();
  final S3Service _s3;

  @override
  Future<Uint8List> fetchBytes(String url, {SizeHint? size}) {
    return _s3.downloadBytes(url, size: size ?? SizeHint.full);
  }
}
