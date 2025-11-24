// // lib/services/Slidshow_Cashing.dart
// import 'dart:async';
// import 'dart:collection';
// import 'dart:io';
// import 'dart:typed_data';
// import 'package:flutter/material.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:reader_app/widgets/common/ImageFetchTypes.dart';

// class _Lru<K, V> {
//   final int max;
//   final _m = LinkedHashMap<K, V>();
//   _Lru(this.max);
//   V? get(K k) { final v = _m.remove(k); if (v != null) _m[k] = v; return v; }
//   void put(K k, V v) { if (_m.containsKey(k)) _m.remove(k); _m[k] = v; if (_m.length > max) _m.remove(_m.keys.first); }
//   bool containsKey(K k) => _m.containsKey(k);
// }

// // Tuning knobs (full-only mode)
// const int _kMemEntries         = 48;   // decoded image providers
// const int _prefetchConcurrency = 3;
// const int _prefetchAhead       = 4;
// const int _prefetchBehind      = 3;

// // Retention
// const Duration _defaultMaxAge   = Duration(days: 7);
// const int      _defaultMaxBytes = 300 * 1024 * 1024; // 300MB

// class SlideshowCaching {
//   final ImageFetcher fetcher;
//   SlideshowCaching({required this.fetcher});

//   // One in-memory LRU of decoded images (full only)
//   final _mem = _Lru<String, ImageProvider>(_kMemEntries);

//   // Dedup in-flight downloads (full only)
//   final _inFlight = <String, Future<Uint8List>>{};

//   // Disk root
//   late Directory _dir;
//   bool _ready = false;

//   // Prefetch queue
//   final Set<String> _queued = <String>{};
//   final Queue<String> _queue = Queue<String>();
//   int _running = 0;

//   // Retention policy
//   Duration _maxAge   = _defaultMaxAge;
//   int      _maxBytes = _defaultMaxBytes;

//   void configure({Duration? maxAge, int? maxBytes}) {
//     if (maxAge  != null) _maxAge  = maxAge;
//     if (maxBytes!= null) _maxBytes= maxBytes;
//   }

//   Future<void> init({required String bookId}) async {
//     if (_ready) return;
//     final base = await getTemporaryDirectory();
//     _dir = Directory('${base.path}/slides_cache/${_sanitize(bookId)}');
//     if (!await _dir.exists()) await _dir.create(recursive: true);
//     _ready = true;
//     unawaited(_enforcePolicy());
//   }

//   // Always returns FULL image provider. SizeHint param kept for API compatibility.
//   Future<ImageProvider> getImageProvider(String url, [SizeHint _ignored = SizeHint.full]) async {
//     if (!_isImage(url)) {
//       throw StateError('Requested ImageProvider for non-image url: $url');
//     }

//     // If cache not ready yet → fetch now, return, and skip disk write.
//     if (!_ready) {
//       final bytes = await _getBytes(url);
//       return MemoryImage(bytes);
//     }

//     // 1) Memory
//     final memHit = _mem.get(url);
//     if (memHit != null) return memHit;

//     // 2) Disk
//     final f = await _file(url);
//     if (await f.exists()) {
//       final b = await f.readAsBytes();
//       final p = MemoryImage(b);
//       _mem.put(url, p);
//       try { await f.setLastModified(DateTime.now()); } catch (_) {}
//       return p;
//     }

//     // 3) Network
//     final b = await _getBytes(url);
//     final p = MemoryImage(b);
//     _mem.put(url, p);
//     await f.writeAsBytes(b, flush: true); // write-through so revisits hit disk
//     unawaited(_enforcePolicy());
//     return p;
//   }

//   /// Prefetch a window of FULL images.
//   void prefetchAround({
//     required List<String> slides,
//     required int currentIndex,
//     int imagesAhead = _prefetchAhead,
//     int imagesBehind = _prefetchBehind,
//     SizeHint size = SizeHint.full, // ignored
//   }) {
//     if (!_ready || slides.isEmpty) return;

//     final start = (currentIndex - imagesBehind).clamp(0, slides.length - 1);
//     final end   = (currentIndex + imagesAhead).clamp(0, slides.length - 1);

//     final ahead = <String>[];
//     final behind = <String>[];
//     for (int i = start; i <= end; i++) {
//       final url = slides[i];
//       if (!_isImage(url)) continue;
//       if (i >= currentIndex) ahead.add(url); else behind.add(url);
//     }

//     _enqueueMany(ahead);
//     _enqueueMany(behind);

//     // Prune old disk files far behind
//     final pruneBefore = currentIndex - (imagesBehind + 6);
//     if (pruneBefore > 0) _pruneDisk(slides, pruneBefore);
//   }

//   /// No-op in full-only mode (kept for API compatibility).
//   Future<bool> ensureFull(String url) async => false;

//   // ---- queue ----

//   void _enqueueMany(List<String> urls) {
//     for (final url in urls) { _enqueue(url); }
//     _drain();
//   }

//   void _enqueue(String url) async {
//     if (_mem.containsKey(url)) return;

//     final f = await _file(url);
//     if (await f.exists()) return;

//     if (_queued.contains(url)) return;
//     _queued.add(url);
//     _queue.addLast(url);
//   }

//   void _drain() {
//     while (_running < _prefetchConcurrency && _queue.isNotEmpty) {
//       final url = _queue.removeFirst();
//       _running++;
//       _runTicket(url).whenComplete(() {
//         _running--;
//         _queued.remove(url);
//         if (_queue.isNotEmpty) scheduleMicrotask(_drain);
//       });
//     }
//   }

//   Future<void> _runTicket(String url) async {
//     try {
//       final b = await _getBytes(url);
//       _mem.put(url, MemoryImage(b));
//       final f = await _file(url);
//       await f.writeAsBytes(b, flush: false);
//     } catch (_) {
//       // ignore prefetch errors
//     }
//   }

//   // ---- helpers ----

//   Future<Uint8List> _getBytes(String url) {
//     final existing = _inFlight[url];
//     if (existing != null) return existing;
//     final fut = fetcher.fetchBytes(url, size: SizeHint.full)
//       .whenComplete(() => _inFlight.remove(url));
//     _inFlight[url] = fut;
//     return fut;
//   }

//   static bool _isImage(String url) {
//     final lower = url.toLowerCase();
//     return lower.endsWith('.jpg') ||
//            lower.endsWith('.jpeg') ||
//            lower.endsWith('.png') ||
//            lower.endsWith('.webp') ||
//            lower.endsWith('.avif');
//   }

//   Future<File> _file(String url) async {
//     // Full-only: single file per URL with suffix '.f'
//     return File('${_dir.path}/${_sanitize(url)}.f');
//   }

//   Future<void> _pruneDisk(List<String> urls, int beforeExclusive) async {
//     for (int i = 0; i < beforeExclusive && i < urls.length; i++) {
//       final url = urls[i];
//       if (!_isImage(url)) continue;
//       final f = await _file(url);
//       if (await f.exists()) { try { await f.delete(); } catch (_) {} }
//     }
//   }

//   Future<void> _enforcePolicy() async {
//     try {
//       if (!await _dir.exists()) return;
//       final now = DateTime.now();

//       // Collect files (Stream -> List)
//       final entries = await _dir.list(recursive: false).toList();
//       final files = entries.where((e) => e is File).cast<File>().toList();

//       // 1) TTL
//       for (final f in files) {
//         try {
//           final stat = await f.stat();
//           final age = now.difference(stat.modified);
//           if (age > _maxAge) { await f.delete(); }
//         } catch (_) {}
//       }

//       final freshEntries = await _dir.list(recursive: false).toList();
//       final freshFiles = freshEntries.where((e) => e is File).cast<File>().toList();

//       // 2) Size cap
//       int totalBytes = 0;
//       final stats = <File, FileStat>{};
//       for (final f in freshFiles) {
//         try {
//           final s = await f.stat();
//           stats[f] = s;
//           totalBytes += s.size;
//         } catch (_) {}
//       }

//       if (totalBytes > _maxBytes) {
//         final byOldest = stats.entries.toList()
//           ..sort((a, b) => a.value.modified.compareTo(b.value.modified));
//         var bytes = totalBytes;
//         for (final e in byOldest) {
//           if (bytes <= _maxBytes) break;
//           try { await e.key.delete(); } catch (_) {}
//           bytes -= e.value.size;
//         }
//       }
//     } catch (_) { /* best-effort */ }
//   }

//   static String _sanitize(String s) {
//     final sanitized = s.replaceAll(RegExp(r'[^A-Za-z0-9._-]'), '_');
//     return sanitized.length > 120 ? sanitized.substring(0, 120) : sanitized;
//   }
// }
// lib/services/Slidshow_Cashing.dart
import 'dart:async';
import 'dart:collection';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:reader_app/widgets/common/ImageFetchTypes.dart'; // provides SizeHint + ImageFetcher

class _Lru<K, V> {
  final int max;
  final _m = LinkedHashMap<K, V>();
  _Lru(this.max);
  V? get(K k) {
    final v = _m.remove(k);
    if (v != null) _m[k] = v;
    return v;
  }
  void put(K k, V v) {
    if (_m.containsKey(k)) _m.remove(k);
    _m[k] = v;
    if (_m.length > max) _m.remove(_m.keys.first);
  }
  bool containsKey(K k) => _m.containsKey(k);
}

// ====== Tuning knobs ======
const int _kMemEntries         = 48; // decoded image providers (any size)
const int _prefetchConcurrency = 3;
const int _prefetchAhead = 4;
const int _prefetchBehind = 3;

// Retention
const Duration _defaultMaxAge   = Duration(days: 7);
const int      _defaultMaxBytes = 300 * 1024 * 1024; // 300 MB

// ====== Helper: map SizeHint -> target decode width (logical px) ======
int? _targetWidth(SizeHint s) {
  switch (s) {
    case SizeHint.full:   return null; // keep original decode size
    case SizeHint.medium: return 600;  // good for full-screen phones
    default:               return 200;  // thumb/other small variants
  }
}

// Build a stable cache key that includes size variant
String _keyFor(String url, SizeHint s) {
  final w = _targetWidth(s);
  return w == null ? url : '$url@w$w';
}

// Create an ImageProvider from bytes, optionally decoding to a smaller size
ImageProvider _providerFor(Uint8List bytes, SizeHint s) {
  final base = MemoryImage(bytes);
  final w = _targetWidth(s);
  return (w == null) ? base : ResizeImage(base, width: w);
}

// Queue ticket (url + size)
class _Ticket {
  final String url;
  final SizeHint size;
  _Ticket(this.url, this.size);

  // unique key string for sets/queues
  String get key => _keyFor(url, size);
}

class SlideshowCaching {
  final ImageFetcher fetcher;
  SlideshowCaching({required this.fetcher});

  // In-memory LRU of decoded providers (keyed by url@size)
  final _mem = _Lru<String, ImageProvider>(_kMemEntries);

  // Dedup in-flight downloads (per original URL)
  final _inFlight = <String, Future<Uint8List>>{};

  // Disk root
  late Directory _dir;
  bool _ready = false;

  // Prefetch queue
  final Set<String> _queuedKeys = <String>{};
  final Queue<_Ticket> _queue = Queue<_Ticket>();
  int _running = 0;

  // Retention policy
  Duration _maxAge = _defaultMaxAge;
  int _maxBytes = _defaultMaxBytes;

  void configure({Duration? maxAge, int? maxBytes}) {
    if (maxAge != null) _maxAge = maxAge;
    if (maxBytes != null) _maxBytes = maxBytes;
  }

  Future<void> init({required String bookId}) async {
    if (_ready) return;
    final base = await getTemporaryDirectory();
    _dir = Directory('${base.path}/slides_cache/${_sanitize(bookId)}');
    if (!await _dir.exists()) await _dir.create(recursive: true);
    _ready = true;
    unawaited(_enforcePolicy());
  }

  /// Get an ImageProvider for [url] at a given [size] (thumb/medium/full).
  /// - Uses memory LRU -> disk file -> network fetch.
  Future<ImageProvider> getImageProvider(
    String url, [
    SizeHint size = SizeHint.full,
  ]) async {
    if (!_isImage(url)) {
      throw StateError('Requested ImageProvider for non-image url: $url');
    }

    final key = _keyFor(url, size);

    // If cache not ready yet → fetch now (no disk), still size-aware.
    if (!_ready) {
      final bytes = await _getBytes(url);
      return _providerFor(bytes, size);
    }

    // 1) Memory
    final memHit = _mem.get(key);
    if (memHit != null) return memHit;

    // 2) Disk (variant per key)
    final f = await _fileForKey(key);
    if (await f.exists()) {
      final b = await f.readAsBytes();
      final p = _providerFor(b, size);
      _mem.put(key, p);
      try { await f.setLastModified(DateTime.now()); } catch (_) {}
      return p;
    }

    // 3) Network
    final b = await _getBytes(url);
    final p = _providerFor(b, size);
    _mem.put(key, p);
    await f.writeAsBytes(b, flush: true); // write-through so revisits hit disk
    unawaited(_enforcePolicy());
    return p;
  }

  /// Prefetch a window of images around the current index at the given [size].
  void prefetchAround({
    required List<String> slides,
    required int currentIndex,
    int imagesAhead = _prefetchAhead,
    int imagesBehind = _prefetchBehind,
    SizeHint size = SizeHint.full,
  }) {
    if (!_ready || slides.isEmpty) return;

    final start = (currentIndex - imagesBehind).clamp(0, slides.length - 1);
    final end = (currentIndex + imagesAhead).clamp(0, slides.length - 1);

    final ahead = <String>[];
    final behind = <String>[];
    for (int i = start; i <= end; i++) {
      final url = slides[i];
      if (!_isImage(url)) continue;
      if (i >= currentIndex)
        ahead.add(url);
      else
        behind.add(url);
    }

    _enqueueMany(ahead, size);
    _enqueueMany(behind, size);

    // Prune disk files far behind
    final pruneBefore = currentIndex - (imagesBehind + 6);
    if (pruneBefore > 0) _pruneDisk(slides, pruneBefore);
  }

  /// Kept for API compatibility (full-only legacy). No-op.
  Future<bool> ensureFull(String url) async => false;

  // ---- queue ----

  void _enqueueMany(List<String> urls, SizeHint size) {
    for (final url in urls) {
      _enqueue(_Ticket(url, size));
    }
    _drain();
  }

  Future<void> _enqueue(_Ticket t) async {
    final key = t.key;

    if (_mem.containsKey(key)) return;

    final f = await _fileForKey(key);
    if (await f.exists()) return;

    if (_queuedKeys.contains(key)) return;
    _queuedKeys.add(key);
    _queue.addLast(t);
  }

  void _drain() {
    while (_running < _prefetchConcurrency && _queue.isNotEmpty) {
      final ticket = _queue.removeFirst();
      _running++;
      _runTicket(ticket).whenComplete(() {
        _running--;
        _queuedKeys.remove(ticket.key);
        if (_queue.isNotEmpty) scheduleMicrotask(_drain);
      });
    }
  }

  Future<void> _runTicket(_Ticket t) async {
    try {
      final b = await _getBytes(t.url);
      _mem.put(t.key, _providerFor(b, t.size));
      final f = await _fileForKey(t.key);
      await f.writeAsBytes(b, flush: false);
    } catch (_) {
      // ignore prefetch errors
    }
  }

  // ---- helpers ----

  // Dedup network fetches by original URL
  Future<Uint8List> _getBytes(String url) {
    final existing = _inFlight[url];
    if (existing != null) return existing;
    final fut = fetcher
        .fetchBytes(url, size: SizeHint.full)
        .whenComplete(() => _inFlight.remove(url));
    _inFlight[url] = fut;
    return fut;
  }

  static bool _isImage(String url) {
    final lower = url.toLowerCase();
    return lower.endsWith('.jpg') ||
        lower.endsWith('.jpeg') ||
        lower.endsWith('.png') ||
        lower.endsWith('.webp') ||
        lower.endsWith('.avif');
  }

  // Disk filename is keyed by (url + size) to keep variants independent
  Future<File> _fileForKey(String key) async {
    return File('${_dir.path}/${_sanitize(key)}.f');
  }

  Future<void> _pruneDisk(List<String> urls, int beforeExclusive) async {
    for (int i = 0; i < beforeExclusive && i < urls.length; i++) {
      final url = urls[i];
      if (!_isImage(url)) continue;

      // Remove all known variants for that url (thumb/medium/full)
      for (final s in SizeHint.values) {
        final f = await _fileForKey(_keyFor(url, s));
        if (await f.exists()) { try { await f.delete(); } catch (_) {} }
      }
    }
  }

  Future<void> _enforcePolicy() async {
    try {
      if (!await _dir.exists()) return;
      final now = DateTime.now();

      // Collect files
      final entries = await _dir.list(recursive: false).toList();
      final files = entries.where((e) => e is File).cast<File>().toList();

      // 1) TTL
      for (final f in files) {
        try {
          final stat = await f.stat();
          final age = now.difference(stat.modified);
          if (age > _maxAge) {
            await f.delete();
          }
        } catch (_) {}
      }

      final freshEntries = await _dir.list(recursive: false).toList();
      final freshFiles =
          freshEntries.where((e) => e is File).cast<File>().toList();

      // 2) Size cap
      int totalBytes = 0;
      final stats = <File, FileStat>{};
      for (final f in freshFiles) {
        try {
          final s = await f.stat();
          stats[f] = s;
          totalBytes += s.size;
        } catch (_) {}
      }

      if (totalBytes > _maxBytes) {
        final byOldest = stats.entries.toList()
          ..sort((a, b) => a.value.modified.compareTo(b.value.modified));
        var bytes = totalBytes;
        for (final e in byOldest) {
          if (bytes <= _maxBytes) break;
          try {
            await e.key.delete();
          } catch (_) {}
          bytes -= e.value.size;
        }
      }
    } catch (_) {/* best-effort */}
    } catch (_) {/* best-effort */}
  }

  static String _sanitize(String s) {
    final sanitized = s.replaceAll(RegExp(r'[^A-Za-z0-9._-]'), '_');
    return sanitized.length > 120 ? sanitized.substring(0, 120) : sanitized;
  }
}