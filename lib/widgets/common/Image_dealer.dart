// lib/widgets/slideshow/image_dealer.dart
import 'package:flutter/material.dart';
import 'package:reader_app/Network/cache/Slidshow_Cashing.dart';

import 'package:reader_app/widgets/common/ImageFetchTypes.dart';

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
    final p = await widget.cache.getImageProvider(widget.imageUrl, SizeHint.medium);
    if (!mounted) return;
    setState(() => _provider = p);

    // quietly upgrade to full after ~800ms if user lingers
    _cancelLinger = widget.cache.scheduleLingerUpgrade(widget.imageUrl);
  }

  Future<void> _ensureFullNow() async {
    await widget.cache.ensureFull(widget.imageUrl);
    final full = await widget.cache.getImageProvider(widget.imageUrl, SizeHint.full);
    if (!mounted) return;
    setState(() => _provider = full);
  }

  @override
  Widget build(BuildContext context) {
    if (_provider == null) {
      return const Center(child: CircularProgressIndicator());
    }
    return GestureDetector(
      onScaleStart: (_) => _ensureFullNow(), // pinch-zoom → full immediately
      child: Image(image: _provider!, fit: BoxFit.contain),
    );
  }
}
