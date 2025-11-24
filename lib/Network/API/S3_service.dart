
// import 'dart:typed_data';
// import 'package:flutter/widgets.dart';
// import 'package:flutter/material.dart' show BoxFit, SizedBox, Text;
// import 'package:amplify_flutter/amplify_flutter.dart';
// import 'package:lottie/lottie.dart';

// import 'package:reader_app/widgets/common/ImageFetchTypes.dart';

// /// Force all requests to use the original key (no _m variants).
// const bool kForceFullOnly = true;

// typedef VariantMapper = String Function(String key, SizeHint size);

// class S3Service {
//   S3Service({VariantMapper? mapper})
//       : _mapper = mapper ?? _defaultMapper;

//   final VariantMapper _mapper;

//   // Small in-memory bytes cache to avoid repeat downloads on quick rebuilds.
//   static const int _maxMemEntries = 48;
//   static final Map<String, Uint8List> _memBytes = <String, Uint8List>{};

//   static String _ck(String key) => key; // ignoring size entirely

//   static void _putMem(String key, Uint8List b) {
//     if (_memBytes.length >= _maxMemEntries) {
//       _memBytes.remove(_memBytes.keys.first);
//     }
//     _memBytes[_ck(key)] = b;
//   }

//   static Uint8List? _getMem(String key) => _memBytes[_ck(key)];

//   static String _defaultMapper(String key, SizeHint size) {
//     // Full-only mode: always return original key.
//     if (kForceFullOnly) return key;
//     // (If you ever re-enable mediums, you can add mapping here.)
//     return key;
//   }

//   /// Download bytes from S3 using the *exact* storage path string.
//   /// IMPORTANT: `key` should already include "public/..." or "protected/<id>/..." etc.
//   Future<Uint8List> downloadBytes(
//     String key, {
//     SizeHint size = SizeHint.full, // ignored in full-only mode
//   }) async {
//     // Memory cache first.
//     final hit = _getMem(key);
//     if (hit != null) return hit;

//     final mapped = _mapper(key, size);
//     try {
//       safePrint('[S3] download: "$mapped" (full-only)');
//       final res = await Amplify.Storage
//           .downloadData(path: StoragePath.fromString(mapped))
//           .result;
//       final bytes = Uint8List.fromList(res.bytes);
//       _putMem(key, bytes);
//       return bytes;
//     } catch (e) {
//       safePrint('[S3] download failed for "$mapped": $e');
//       rethrow;
//     }
//   }

//   Future<ImageProvider> imageProvider(
//     String key, {
//     SizeHint size = SizeHint.full, // ignored
//   }) async {
//     final bytes = await downloadBytes(key, size: size);
//     return MemoryImage(bytes);
//   }

//   // ---- Legacy widget API (not used by slideshow; kept for compatibility)

//   @Deprecated('Use downloadBytes()/imageProvider() and build widgets in UI.')
//   static Future<Widget> downloadMedia(String key) async {
//     try {
//       if (key.isEmpty) return const SizedBox();
//       final s3 = S3Service();
//       final data = await s3.downloadBytes(key);
//       final isLottie = key.toLowerCase().endsWith('.json');
//       if (isLottie) {
//         return SizedBox(
//           width: 300,
//           height: 300,
//           child: Lottie.memory(
//             data,
//             fit: BoxFit.contain,
//             repeat: false,
//             frameRate: FrameRate.max,
//           ),
//         );
//       }
//       return Image.memory(data, fit: BoxFit.contain, gaplessPlayback: true);
//     } catch (e) {
//       return Text('Failed to load: $e');
//     }
//   }

//   S3ImageFetcher asFetcher() => S3ImageFetcher(s3: this);
// }

// class S3ImageFetcher implements ImageFetcher {
//   S3ImageFetcher({S3Service? s3}) : _s3 = s3 ?? S3Service();
//   final S3Service _s3;

//   @override
//   Future<Uint8List> fetchBytes(String url, {SizeHint? size}) {
//     // Always full.
//     return _s3.downloadBytes(url, size: SizeHint.full);
//   }
// }

import 'dart:typed_data';
import 'package:amplify_storage_s3/amplify_storage_s3.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter/material.dart' show BoxFit, SizedBox, Text;
import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:lottie/lottie.dart';
import 'package:reader_app/widgets/common/image_fetch_types.dart';

/// Force all requests to use the original key (no _m variants).
const bool kForceFullOnly = true;

typedef VariantMapper = String Function(String key, SizeHint size);

class S3Service {
  S3Service({VariantMapper? mapper}) : _mapper = mapper ?? _defaultMapper;

  final VariantMapper _mapper;

  // Small in-memory bytes cache to avoid repeat downloads on quick rebuilds.
  static const int _maxMemEntries = 48;
  static final Map<String, Uint8List> _memBytes = <String, Uint8List>{};

  static String _ck(String key) => key;

  static void _putMem(String key, Uint8List b) {
    if (_memBytes.length >= _maxMemEntries) {
      _memBytes.remove(_memBytes.keys.first);
    }
    _memBytes[_ck(key)] = b;
  }

  static Uint8List? _getMem(String key) => _memBytes[_ck(key)];

  static String _defaultMapper(String key, SizeHint size) {
    if (kForceFullOnly) return key;
    return key;
  }

  // --- Core Download Logic (Optimized for Bytes) ---
  Future<Uint8List> downloadBytes(
    String key, {
    SizeHint size = SizeHint.full,
  }) async {
    final hit = _getMem(key);
    if (hit != null) return hit;

    final mapped = _mapper(key, size);
    try {
      // Use downloadData (Bytes) which works with your permissions
      final res = await Amplify.Storage.downloadData(
        path: StoragePath.fromString(mapped),
        options: const StorageDownloadDataOptions(
          pluginOptions: S3DownloadDataPluginOptions(
            getProperties: false,
            useAccelerateEndpoint: false,
          ),
        ),
      ).result;

      final bytes = Uint8List.fromList(res.bytes);
      _putMem(key, bytes);
      return bytes;
    } catch (e) {
      safePrint('[S3] download failed for "$mapped": $e');
      rethrow;
    }
  }

  // --- 1. Method for Library Screens (Fixes your Build Error) ---
  Future<ImageProvider> imageProvider(
    String key, {
    SizeHint size = SizeHint.full,
  }) async {
    final bytes = await downloadBytes(key, size: size);
    
    // OPTIMIZATION: Resize thumbnails for the list view.
    // This prevents the "Saved Books" screen from lagging.
    return ResizeImage(
      MemoryImage(bytes),
      width: 300, // Good size for list thumbnails
    );
  }

  // --- 2. Static Method for Slideshow (Fixes Red Bars) ---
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
            // Optimization: Sync with Flutter frame rate
            frameRate: FrameRate.composition,
          ),
        );
      }

      // Optimization: ResizeImage fixes the Red Bars/Lag
      return Image(
        image: ResizeImage(
          MemoryImage(data),
          width: 800, // Approx screen width for Slideshow
        ),
        fit: BoxFit.contain,
        gaplessPlayback: true, // Prevents flickering
      );
    } catch (e) {
      return Text('Failed: $e');
    }
  }
}