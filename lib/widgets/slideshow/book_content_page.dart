import 'package:flutter/material.dart';
import 'package:reader_app/models/Slide.dart';
import 'package:reader_app/Network/API/S3_service.dart';

class BookContentPage extends StatefulWidget {
  final Slide? slide;
  final bool isActive;
  final int index;
  final int totalPages;

  const BookContentPage({
    super.key,
    required this.slide,
    required this.isActive,
    required this.index,
    required this.totalPages,
  });

  @override
  State<BookContentPage> createState() => _BookContentPageState();
}

class _BookContentPageState extends State<BookContentPage>
    with
        AutomaticKeepAliveClientMixin<BookContentPage>,
        TickerProviderStateMixin {
  @override
  bool get wantKeepAlive => true;

  // We keep the built media widget so it is not recreated unless we choose to.
  Widget? _media;
  Future<Widget>? _mediaFuture;

  // A key that we rotate ONLY when we want to restart Lottie from the beginning.
  int _mediaEpoch = 0;
  Key _mediaKey = const ValueKey<int>(0);

  late final ScrollController _scrollController;
  bool _showProgress = false;
  int _rebuildSeed = 0;

  late final AnimationController _appearCtrl;
  late final Animation<double> _fade;
  late final Animation<double> _scale;

  String get _url => widget.slide?.imageUrl ?? '';

  @override
  void initState() {
    super.initState();

    _mediaFuture = _url.isEmpty
        ? Future.value(const SizedBox())
        : S3Service.downloadMedia(_url);

    _scrollController = ScrollController()
      ..addListener(() {
        final shouldShow = _scrollController.offset > 100;
        if (shouldShow != _showProgress) {
          setState(() => _showProgress = shouldShow);
        }
      });

    _appearCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 450),
    );
    _fade = CurvedAnimation(
      parent: _appearCtrl,
      curve: const Interval(0.0, 0.7, curve: Curves.easeOut),
    );
    _scale = Tween(begin: 0.985, end: 1.0).animate(
      CurvedAnimation(parent: _appearCtrl, curve: Curves.easeOutCubic),
    );

    if (widget.isActive) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        setState(() {
          _rebuildSeed++;
          // First time we land on a page, start fresh.
          _mediaKey = ValueKey<int>(++_mediaEpoch);
        });
        _appearCtrl.forward(from: 0);
      });
    }
  }

  @override
  void didUpdateWidget(covariant BookContentPage oldWidget) {
    super.didUpdateWidget(oldWidget);

    // If the slide URL changed, refetch (but still build it once).
    final oldUrl = oldWidget.slide?.imageUrl;
    if (oldUrl != _url) {
      _media = null;
      _mediaFuture = _url.isEmpty
          ? Future.value(const SizedBox())
          : S3Service.downloadMedia(_url);
      // Also rotate key so any Lottie for the new URL starts from frame 0.
      _mediaKey = ValueKey<int>(++_mediaEpoch);
      setState(() {});
    }

    // Page became active again → restart appear anim + rotate media key to restart Lottie.
    if (widget.isActive && !oldWidget.isActive) {
      _mediaKey = ValueKey<int>(++_mediaEpoch); // restart Lottie cleanly
      _appearCtrl.forward(from: 0);
      setState(() {}); // apply the new key
    }
  }

  @override
  void dispose() {
    _appearCtrl.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final cs = Theme.of(context).colorScheme;
    final text = widget.slide?.text.trim() ?? '';

    return Stack(
      children: [
        // Background gradient (own layer to avoid repaints)
        Positioned.fill(
          child: RepaintBoundary(
            // OPTIMIZATION: Isolate gradient painting
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                  colors: [
                    cs.primary.withOpacity(0.12),
                    cs.surface,
                    cs.primary.withOpacity(0.08),
                  ],
                ),
              ),
            ),
          ),
        ),

        // Progress bubble
        AnimatedPositioned(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          top: _showProgress ? 18 : -48,
          left: 0,
          right: 0,
          child: Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: cs.surface.withOpacity(0.9),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Theme.of(context).shadowColor.withOpacity(0.13),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
                border: Border.all(color: cs.primary.withOpacity(0.08)),
              ),
              child: Text(
                '${widget.index + 1} / ${widget.totalPages}',
                style: TextStyle(
                    color: cs.onSurface.withOpacity(0.7), fontSize: 12),
              ),
            ),
          ),
        ),

        // Main content
        SingleChildScrollView(
          controller: _scrollController,
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedBuilder(
                animation: _appearCtrl,
                builder: (_, child) => Opacity(
                  opacity: _fade.value,
                  child: Transform.scale(
                    scale: _scale.value,
                    child: RepaintBoundary(child: child!),
                  ),
                ),
                child: KeyedSubtree(
                  key: ValueKey(_rebuildSeed),
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 20),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Theme.of(context).shadowColor.withOpacity(0.2),
                          blurRadius: 25,
                          offset: const Offset(0, 12),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(24),
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: cs.surface,
                          border: Border.all(
                            color: cs.primary.withOpacity(0.08),
                          ),
                        ),
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxHeight: 420),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              // Once media is built, show it with a key we can bump to restart Lottie.
                              if (_media != null)
                                RepaintBoundary(
                                  child: TickerMode(
                                    enabled:
                                        widget.isActive, // pause off-screen
                                    child: KeyedSubtree(
                                      key:
                                          _mediaKey, // rotate to restart animation
                                      child: FittedBox(
                                        fit: BoxFit.contain,
                                        alignment: Alignment.center,
                                        child: _media!,
                                      ),
                                    ),
                                  ),
                                ),

                              // Initial build/fetch — build once and store.
                              if (_media == null)
                                FutureBuilder<Widget>(
                                  future: _mediaFuture,
                                  builder: (context, snapshot) {
                                    if (snapshot.connectionState !=
                                        ConnectionState.done) {
                                      return const Center(
                                        child: Padding(
                                          padding: EdgeInsets.all(16.0),
                                          child: CircularProgressIndicator(),
                                        ),
                                      );
                                    }
                                    if (!snapshot.hasData ||
                                        snapshot.data == null) {
                                      return const Center(
                                          child: Text('تعذر تحميل الصورة'));
                                    }
                                    WidgetsBinding.instance
                                        .addPostFrameCallback((_) {
                                      if (!mounted) return;
                                      setState(() {
                                        _media = snapshot.data!;
                                        // ensure first show starts fresh
                                        _mediaKey =
                                            ValueKey<int>(++_mediaEpoch);
                                      });
                                    });
                                    return const SizedBox.shrink();
                                  },
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              if (text.isNotEmpty)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                  decoration: BoxDecoration(
                    color: cs.surface,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Theme.of(context).shadowColor.withOpacity(0.1),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                    border: Border.all(
                      color: cs.primary.withOpacity(0.06),
                    ),
                  ),
                  child: Text(
                    text,
                    textAlign: TextAlign.start,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: cs.onSurface.withOpacity(0.85),
                      height: 1.45,
                    ),
                  ),
                ),
              const SizedBox(height: 60),
              _SwipeHintRow(),
            ],
          ),
        ),
      ],
    );
  }
}

class _SwipeHintRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Column(
      children: [
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.swipe_right,
                color: cs.onSurface.withOpacity(0.4), size: 18),
            const SizedBox(width: 12),
            Icon(Icons.swipe_left,
                color: cs.onSurface.withOpacity(0.4), size: 18),
          ],
        ),
      ],
    );
  }
}
