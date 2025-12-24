// import 'dart:async';

// import 'package:amplify_flutter/amplify_flutter.dart';
// import 'package:amplify_storage_s3/amplify_storage_s3.dart';
// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/rendering.dart';
// import 'package:provider/provider.dart';

// import 'package:reader_app/models/Slide.dart';
// import 'package:reader_app/providers/read_progress_provider.dart';
// import 'package:reader_app/widgets/slideshow/book_content_page.dart';

// class BookContentScreen extends StatefulWidget {
//   const BookContentScreen({
//     super.key,
//     required this.readSlides,
//     required this.readTitle,
//     required this.bookId,
//   });

//   final List<Slide?> readSlides;
//   final String readTitle;
//   final String bookId;

//   @override
//   State<BookContentScreen> createState() => _BookContentScreenState();
// }

// class _BookContentScreenState extends State<BookContentScreen> {
//   late final PageController _pageController =
//       PageController(viewportFraction: 0.98);

//   final ValueNotifier<int> _currentIndex = ValueNotifier<int>(0);
//   final ValueNotifier<bool> _settled = ValueNotifier<bool>(true);

//   Timer? _prefetchDebounce;

//   List<Slide?> get _slides => widget.readSlides;

//   @override
//   void initState() {
//     super.initState();
//     // Prefetch the first few images immediately
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       _precacheAround(context, 0);
//     });
//   }

//   @override
//   void dispose() {
//     _prefetchDebounce?.cancel();
//     _pageController.dispose();
//     _currentIndex.dispose();
//     _settled.dispose();
//     super.dispose();
//   }

//   void _onPageChanged(int i) {
//     _currentIndex.value = i;
//     context.read<ReadProgressProvider>().updatePage(i);

//     _prefetchDebounce?.cancel();
//     _prefetchDebounce = Timer(const Duration(milliseconds: 100), () {
//       _precacheAround(context, i);
//     });
//   }

//   /// [OPTIMIZED] Prefetch logic that resolves S3 keys to URLs
//   Future<void> _precacheAround(BuildContext context, int index) async {
//     if (!mounted) return;

//     // Define which indexes to prefetch (Current + Next 2)
//     final indexesToCache = [index, index + 1, index + 2];

//     for (final i in indexesToCache) {
//       if (i < 0 || i >= _slides.length) continue;

//       final key = _slides[i]?.imageUrl ?? '';
//       if (key.isEmpty) continue;

//       // 1. Resolve S3 Key to Real URL
//       String realUrl = key;
//       if (!key.startsWith('http')) {
//         try {
//           final result = await Amplify.Storage.getUrl(
//             path: StoragePath.fromString(key),
//             options: const StorageGetUrlOptions(
//               pluginOptions: S3GetUrlPluginOptions(
//                 validateObjectExistence: false,
//                 expiresIn: Duration(days: 1),
//               ),
//             ),
//           ).result;
//           realUrl = result.url.toString();
//         } catch (e) {
//           debugPrint('Prefetch error for index $i: $e');
//           continue;
//         }
//       }

//       // 2. Start downloading the image in background
//       if (mounted && realUrl.isNotEmpty) {
//         // ignore: use_build_context_synchronously
//         precacheImage(
//           CachedNetworkImageProvider(realUrl),
//           context,
//         );
//       }
//     }
//   }

//   Widget _buildAnimatedPage({
//     required int i,
//     required int currentIndex,
//     required bool settled,
//   }) {
//     return AnimatedBuilder(
//       animation: _pageController,
//       builder: (context, child) {
//         final double page = _pageController.hasClients
//             ? (_pageController.page ?? _currentIndex.value.toDouble())
//             : _currentIndex.value.toDouble();

//         final double delta = (i - page).clamp(-1.0, 1.0);
//         final double scale = 1.0 - (0.04 * delta.abs());
//         final double fade = 1.0 - (0.15 * delta.abs());
//         final double shiftX = 12.0 * delta;

//         return Opacity(
//           opacity: fade,
//           child: Transform.translate(
//             offset: Offset(shiftX, 0),
//             child: Transform.scale(
//               scale: scale,
//               alignment: Alignment.center,
//               child: child,
//             ),
//           ),
//         );
//       },
//       child: BookContentPage(
//         key: ValueKey(i),
//         slide: _slides[i],
//         isActive: settled && (i == currentIndex),
//         index: i,
//         totalPages: _slides.length,
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text(widget.readTitle)),
//       body: NotificationListener<ScrollNotification>(
//         onNotification: (n) {
//           if (n is ScrollStartNotification) _settled.value = false;
//           if (n is ScrollEndNotification ||
//               (n is UserScrollNotification &&
//                   n.direction == ScrollDirection.idle)) {
//             _settled.value = true;
//           }
//           return false;
//         },
//         child: ValueListenableBuilder<int>(
//           valueListenable: _currentIndex,
//           builder: (_, ci, __) {
//             return ValueListenableBuilder<bool>(
//               valueListenable: _settled,
//               builder: (_, settled, __) {
//                 return PageView.builder(
//                   controller: _pageController,
//                   physics: const PageScrollPhysics(),
//                   itemCount: _slides.length,
//                   onPageChanged: _onPageChanged,
//                   allowImplicitScrolling: true, // Keep this true!
//                   itemBuilder: (_, i) => _buildAnimatedPage(
//                     i: i,
//                     currentIndex: ci,
//                     settled: settled,
//                   ),
//                 );
//               },
//             );
//           },
//         ),
//       ),
//     );
//   }
// }
import 'dart:async';
import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:amplify_storage_s3/amplify_storage_s3.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:provider/provider.dart';

import 'package:reader_app/Network/API/api_service.dart';
import 'package:reader_app/models/Slide.dart';
import 'package:reader_app/providers/read_progress_provider.dart';
import 'package:reader_app/providers/user_provider.dart';
import 'package:reader_app/widgets/slideshow/book_content_page.dart';

class BookContentScreen extends StatefulWidget {
  const BookContentScreen({
    super.key,
    required this.readSlides,
    required this.readTitle,
    required this.bookId,
    this.initialPage = 0,
  });

  final List<Slide?> readSlides;
  final String readTitle;
  final String bookId;

  @override
  @override
  State<BookContentScreen> createState() => _BookContentScreenState();

  final int initialPage;
}

class _BookContentScreenState extends State<BookContentScreen> {
  late final PageController _pageController;

  late final ValueNotifier<int> _currentIndex;
  final ValueNotifier<bool> _settled = ValueNotifier<bool>(true);

  Timer? _prefetchDebounce;

  // Tracking reading time
  DateTime? _startTime;
  UserProvider? _userProvider;

  List<Slide?> get _slides => widget.readSlides;

  @override
  void initState() {
    super.initState();
    _startTime = DateTime.now();

    // Initialize current index and page controller with initial page
    _currentIndex = ValueNotifier<int>(widget.initialPage);
    _pageController =
        PageController(viewportFraction: 0.98, initialPage: widget.initialPage);

    // IMPORTANT: Set the current book in the provider so progress saving works
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context
            .read<ReadProgressProvider>()
            .setCurrentBook(widget.bookId, widget.readTitle);
        // Also ensure the provider knows the current page immediately
        if (widget.initialPage > 0) {
          context.read<ReadProgressProvider>().updatePage(widget.initialPage);
        }
        context
            .read<ReadProgressProvider>()
            .setTotalPages(widget.readSlides.length);
      }
      _precacheAround(context, widget.initialPage);
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Capture the provider reference while context is valid so we can use it in dispose
    _userProvider = Provider.of<UserProvider>(context, listen: false);
  }

  @override
  void dispose() {
    _recordReadingSession();
    _prefetchDebounce?.cancel();
    _pageController.dispose();
    _currentIndex.dispose();
    _settled.dispose();
    super.dispose();
  }

  void _recordReadingSession() {
    if (_startTime != null && _userProvider != null) {
      final duration = DateTime.now().difference(_startTime!);
      final seconds = duration.inSeconds;
      // Only update if user read for at least a few seconds to avoid noise
      if (seconds > 5) {
        // Schedule the update to avoid "widget tree locked" error during dispose
        Future.microtask(() => _userProvider!.updateReadingTime(seconds));
      }
    }
  }

  void _onPageChanged(int i) {
    _currentIndex.value = i;
    context.read<ReadProgressProvider>().updatePage(i);

    _prefetchDebounce?.cancel();
    _prefetchDebounce = Timer(const Duration(milliseconds: 100), () {
      _precacheAround(context, i);
    });
  }

  Future<void> _precacheAround(BuildContext context, int index) async {
    if (!mounted) return;

    final indexesToCache = [index, index + 1, index + 2];

    for (final i in indexesToCache) {
      if (i < 0 || i >= _slides.length) continue;

      final key = _slides[i]?.imageUrl ?? '';
      if (key.isEmpty) continue;

      String realUrl = key;
      if (!key.startsWith('http')) {
        try {
          final result = await Amplify.Storage.getUrl(
            path: StoragePath.fromString(key),
            options: const StorageGetUrlOptions(
              pluginOptions: S3GetUrlPluginOptions(
                // 🛑 FIX: Set this to TRUE to prevent caching XML errors
                validateObjectExistence: true,
                expiresIn: Duration(days: 1),
              ),
            ),
          ).result;
          realUrl = result.url.toString();
        } catch (e) {
          debugPrint('Prefetch error for index $i: $e');
          continue;
        }
      }

      if (mounted && realUrl.isNotEmpty) {
        // ignore: use_build_context_synchronously
        precacheImage(
          CachedNetworkImageProvider(realUrl),
          context,
        );
      }
    }
  }

  Widget _buildAnimatedPage({
    required int i,
    required int currentIndex,
    required bool settled,
  }) {
    return AnimatedBuilder(
      animation: _pageController,
      builder: (context, child) {
        final double page = _pageController.hasClients
            ? (_pageController.page ?? _currentIndex.value.toDouble())
            : _currentIndex.value.toDouble();

        final double delta = (i - page).clamp(-1.0, 1.0);
        final double scale = 1.0 - (0.04 * delta.abs());
        final double fade = 1.0 - (0.15 * delta.abs());
        final double shiftX = 12.0 * delta;

        return Opacity(
          opacity: fade,
          child: Transform.translate(
            offset: Offset(shiftX, 0),
            child: Transform.scale(
              scale: scale,
              alignment: Alignment.center,
              child: child,
            ),
          ),
        );
      },
      child: BookContentPage(
        key: ValueKey(i),
        slide: _slides[i],
        isActive: settled && (i == currentIndex),
        index: i,
        totalPages: _slides.length,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.readTitle)),
      floatingActionButton: ValueListenableBuilder<int>(
        valueListenable: _currentIndex,
        builder: (_, index, __) {
          final isLastPage = index == widget.readSlides.length - 1;
          if (!isLastPage) return const SizedBox.shrink();

          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () async {
                final user = context.read<UserProvider>().user;
                if (user == null) return;

                // Show loading dialog
                showDialog(
                  context: context,
                  barrierDismissible: false,
                  builder: (context) => const Center(
                    child: CircularProgressIndicator(),
                  ),
                );

                // Call API to mark as finished
                await context
                    .read<ReadProgressProvider>()
                    .saveProgressImmediate();

                // We use the direct API call here as requested
                // Ideally this should be in a provider
                // ignore: use_build_context_synchronously
                final result = await ApiService.markBookAsFinished(
                  user.id,
                  widget.bookId,
                  index, // current page is the last page
                );

                // ignore: use_build_context_synchronously
                Navigator.pop(context); // Dismiss loading

                if (result != null) {
                  // ignore: use_build_context_synchronously
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('تم إنهاء الكتاب بنجاح!')),
                  );
                  // ignore: use_build_context_synchronously
                  Navigator.pop(context); // Go back to previous screen
                } else {
                  // ignore: use_build_context_synchronously
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('حدث خطأ أثناء إنهاء الكتاب')),
                  );
                }
              },
              label: const Text('إنهاء الكتاب'),
              icon: const Icon(Icons.check_circle),
            ),
          );
        },
      ),
      body: NotificationListener<ScrollNotification>(
        onNotification: (n) {
          if (n is ScrollStartNotification) _settled.value = false;
          if (n is ScrollEndNotification ||
              (n is UserScrollNotification &&
                  n.direction == ScrollDirection.idle)) {
            _settled.value = true;
          }
          return false;
        },
        child: ValueListenableBuilder<int>(
          valueListenable: _currentIndex,
          builder: (_, ci, __) {
            return ValueListenableBuilder<bool>(
              valueListenable: _settled,
              builder: (_, settled, __) {
                return PageView.builder(
                  controller: _pageController,
                  physics: const PageScrollPhysics(),
                  itemCount: _slides.length,
                  onPageChanged: _onPageChanged,
                  allowImplicitScrolling: true,
                  itemBuilder: (_, i) => _buildAnimatedPage(
                    i: i,
                    currentIndex: ci,
                    settled: settled,
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
