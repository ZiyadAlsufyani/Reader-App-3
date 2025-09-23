// lib/services/Slidshow_Cashing.dart
import 'dart:async';
import 'dart:collection';
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';

// Shared types (SizeHint, ImageFetcher)
import 'package:reader_app/widgets/common/ImageFetchTypes.dart';

class _Lru<K, V> {
  final int max;
  final _m = LinkedHashMap<K, V>();
  _Lru(this.max);
  V? get(K k) { final v = _m.remove(k); if (v != null) _m[k] = v; return v; }
  void put(K k, V v) { if (_m.containsKey(k)) _m.remove(k); _m[k] = v; if (_m.length > max) _m.remove(_m.keys.first); }
  bool containsKey(K k) => _m.containsKey(k);
}

class SlideshowCaching {
  final ImageFetcher fetcher;
  SlideshowCaching({required this.fetcher});

  // LRU caches for decoded providers
  final _med  = _Lru<String, ImageProvider>(24);
  final _full = _Lru<String, ImageProvider>(6);

  // Deduplicate in-flight downloads
  final _inM  = <String, Future<Uint8List>>{};
  final _inF  = <String, Future<Uint8List>>{};

  late Directory _dir;
  bool _ready = false;

  Future<void> init({required String bookId}) async {
    if (_ready) return;
    final base = await getTemporaryDirectory();
    _dir = Directory('${base.path}/slides_cache/${_sanitize(bookId)}');
    if (!await _dir.exists()) await _dir.create(recursive: true);
    _ready = true;
  }

  Future<ImageProvider> getImageProvider(String url, [SizeHint size = SizeHint.medium]) async {
    assert(_ready, 'Call init(bookId: ...) first');

    // 1) Memory
    final mem = (size == SizeHint.medium) ? _med.get(url) : _full.get(url);
    if (mem != null) return mem;

    // 2) Disk
    final f = await _file(url, size);
    if (await f.exists()) {
      final b = await f.readAsBytes();
      final p = MemoryImage(b);
      _remember(url, size, p);
      return p;
    }

    // 3) Network
    final b = await _dedup(url, size);
    final p = MemoryImage(b);
    _remember(url, size, p);
    unawaited(f.writeAsBytes(b, flush: false));
    return p;
  }

  /// Ensure the full-res variant is cached. Returns true if a new fetch occurred.
  Future<bool> ensureFull(String url) async {
    if (_full.containsKey(url) || await (await _file(url, SizeHint.full)).exists()) {
      return false;
    }
    final b = await _dedup(url, SizeHint.full);
    _full.put(url, MemoryImage(b));
    unawaited((await _file(url, SizeHint.full)).writeAsBytes(b, flush: false));
    return true;
  }

  /// Prefetch a window of pages around the current index.
  void prefetchAround({
    required List<String> slides,
    required int currentIndex,
    int imagesAhead = 6,
    int imagesBehind = 5,
    SizeHint size = SizeHint.medium,
  }) {
    final start = (currentIndex - imagesBehind).clamp(0, slides.length - 1);
    final end   = (currentIndex + imagesAhead).clamp(0, slides.length - 1);

    for (int i = start; i <= end; i++) {
      _prefetch(slides[i], size);
    }

    // Best-effort prune older disk files far behind current
    final pruneBefore = currentIndex - (imagesBehind + 5);
    if (pruneBefore > 0) _pruneDisk(slides, pruneBefore);
  }

  /// Upgrade to full after a short linger (default 800ms). Returns a cancel function.
  VoidCallback scheduleLingerUpgrade(String url, {Duration delay = const Duration(milliseconds: 800)}) {
    bool cancelled = false;
    final t = Timer(delay, () { if (!cancelled) ensureFull(url); });
    return () { cancelled = true; t.cancel(); };
  }

  // ----- internals -----

  void _remember(String url, SizeHint s, ImageProvider p) {
    (s == SizeHint.medium ? _med : _full).put(url, p);
  }

  Future<File> _file(String url, SizeHint s) async {
    final suf = (s == SizeHint.medium) ? 'm' : 'f';
    return File('${_dir.path}/${_sanitize(url)}.$suf');
  }

  Future<Uint8List> _dedup(String url, SizeHint s) {
    final map = (s == SizeHint.medium) ? _inM : _inF;
    final existing = map[url];
    if (existing != null) return existing;
    final fut = fetcher.fetchBytes(url, size: s).whenComplete(() => map.remove(url));
    map[url] = fut;
    return fut;
  }

  void _prefetch(String url, SizeHint s) async {
    if ((s == SizeHint.medium && _med.containsKey(url)) ||
        (s == SizeHint.full   && _full.containsKey(url))) return;
    final f = await _file(url, s);
    if (await f.exists()) return;

    // Fire & forget
    _dedup(url, s).then((b) async {
      _remember(url, s, MemoryImage(b));
      await f.writeAsBytes(b, flush: false);
    });
  }

  Future<void> _pruneDisk(List<String> urls, int beforeIndexExclusive) async {
    for (int i = 0; i < beforeIndexExclusive && i < urls.length; i++) {
      for (final s in SizeHint.values) {
        final f = await _file(urls[i], s);
        if (await f.exists()) { try { await f.delete(); } catch (_) {} }
      }
    }
  }

  static String _sanitize(String s) =>
      s.replaceAll(RegExp(r'[^A-Za-z0-9._-]'), '_').substring(0, s.length.clamp(0, 120));
}
