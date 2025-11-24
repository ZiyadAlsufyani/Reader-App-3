// lib/widgets/slideshow/image_dealer.dart
import 'package:flutter/material.dart';
import 'package:reader_app/Network/cache/slideshow_cache.dart';
import 'package:reader_app/widgets/common/image_fetch_types.dart';

class ImageDealer extends StatefulWidget {
  final String imageUrl;
  final SlideshowCaching cache;

  const ImageDealer({
    super.key,
    required this.imageUrl,
    required this.cache,
  });

  @override
  State<ImageDealer> createState() => _ImageDealerState();
}

class _ImageDealerState extends State<ImageDealer> {
  ImageProvider? _provider;
  VoidCallback? _cancelLinger;

  @override
  void initState() {
    super.initState();
    _loadMediumThenScheduleFull();
  }

  @override
  void dispose() {
    _cancelLinger?.call();
    super.dispose();
  }

  Future<void> _loadMediumThenScheduleFull() async {
    try {
      if (widget.imageUrl.isEmpty) return;
      final p =
          await widget.cache.getImageProvider(widget.imageUrl, SizeHint.medium);
      if (!mounted) return;
      setState(() => _provider = p);
    } catch (e, st) {
      debugPrint('ImageDealer error for "${widget.imageUrl}": $e\n$st');
      if (!mounted) return;
      setState(() => _provider = null);
    }
  }

  Future<void> _ensureFullNow() async {
    try {
      await widget.cache.ensureFull(widget.imageUrl);
      final full =
          await widget.cache.getImageProvider(widget.imageUrl, SizeHint.full);
      if (!mounted) return;
      setState(() => _provider = full);
    } catch (e, st) {
      debugPrint('ImageDealer upgrade error for "${widget.imageUrl}": $e\n$st');
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.imageUrl.isEmpty) {
      return const Center(child: Text('لا توجد صورة لهذه الشريحة'));
    }
    if (_provider == null) {
      return const Center(child: CircularProgressIndicator());
    }
    return GestureDetector(
      onScaleStart: (_) => _ensureFullNow(), // pinch-zoom → full immediately
      child: Image(image: _provider!, fit: BoxFit.contain),
    );
  }
}
