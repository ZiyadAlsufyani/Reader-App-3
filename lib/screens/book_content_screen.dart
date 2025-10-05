// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:reader_app/models/Slide.dart';
// import 'package:reader_app/providers/read_progress_provider.dart';
// import 'package:reader_app/widgets/slideshow/book_content_page.dart';

// class BookContentScreen extends StatefulWidget {
//   const BookContentScreen(
//       {super.key, required this.readSlides, required this.readTitle});

//   final List<Slide?> readSlides;
//   final String readTitle;
//   @override
//   State<BookContentScreen> createState() => _BookContentScreenState();
// }

// class _BookContentScreenState extends State<BookContentScreen> {
//   final PageController _pageController = PageController();
//   // Future<List<Slide?>>? _futureSlides;

//   @override
//   void initState() {
//     super.initState();
//     Future.microtask(() async {
//       final progressProvider =
//           Provider.of<ReadProgressProvider>(context, listen: false);
//       progressProvider.setTotalPages(widget.readSlides.length);
//       await progressProvider.loadProgress();
//       _pageController.jumpToPage(progressProvider.currentPage);
//     });
//   }
//   // Start by getting the read slides from API services
//   // @override
//   // void initState() {
//   //   super.initState();
//   //   _futureSlides = ApiService.listSlidesByRead(widget.readId);
//   // }

//   void _onPageChanged(int index) {
//     final provider = Provider.of<ReadProgressProvider>(context, listen: false);
//     provider.updatePage(index);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final progressProvider = Provider.of<ReadProgressProvider>(context);

//     return Directionality(
//       textDirection: TextDirection.rtl,
//       child: Scaffold(
//         appBar: AppBar(
//           title: Text(widget.readTitle),
//           leading: IconButton(
//             icon: const Icon(Icons.arrow_back),
//             onPressed: () {
//               Navigator.pop(context);
//             },
//           ),
//         ),
//         body: widget.readSlides.isEmpty
//             ? const Center(child: Text('لا توجد شرائح لهذا الكتاب.'))
//             : Column(
//                 children: [
//                   Expanded(
//                     child: PageView.builder(
//                       controller: _pageController,
//                       itemCount: widget.readSlides.length,
//                       onPageChanged: _onPageChanged,
//                       itemBuilder: (context, index) {
//                         final slide = widget.readSlides[index];
//                         return slide == null
//                             ? const Center(child: Text('شريحة غير متوفرة'))
//                             : BookContentPage(slide: slide);
//                       },
//                     ),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.all(16.0),
//                     child: progressProvider.currentPage ==
//                             progressProvider.totalPages - 1
//                         ? ElevatedButton(
//                             onPressed: () {
//                               Navigator.pop(context);
//                               progressProvider.loadProgress();
//                             },
//                             child: const Text('إنهاء'),
//                           )
//                         : LinearProgressIndicator(
//                             value: progressProvider.totalPages > 1
//                                 ? progressProvider.currentPage /
//                                     (progressProvider.totalPages - 1)
//                                 : 0.0,
//                             minHeight: 10,
//                             backgroundColor: Colors.grey[300],
//                           ),
//                   ),
//                 ],
//               ),
//       ),
//     );
//   }
// }
// lib/screens/book_content_screen.dart
// lib/screens/book_content_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:reader_app/models/Slide.dart';
import 'package:reader_app/providers/read_progress_provider.dart';
import 'package:reader_app/providers/user_provider.dart';
import 'package:reader_app/widgets/slideshow/book_content_page.dart';
import 'package:reader_app/Network/API/s3_service.dart';
import 'package:reader_app/Network/API/api_service.dart';
import 'package:reader_app/services/book_analytics_mixin.dart';

class BookContentScreen extends StatefulWidget {
  const BookContentScreen({
    super.key,
    required this.readSlides,
    required this.readTitle,
    required this.bookId,
  });

  final List<Slide?> readSlides;
  final String readTitle;
  final String bookId;
  @override
  State<BookContentScreen> createState() => _BookContentScreenState();
}

class _BookContentScreenState extends State<BookContentScreen>
    with BookAnalyticsMixin {
  final PageController _pageController = PageController();

  // how many NEXT pages to warm (content-only)
  static const int _warmAhead = 2;

  @override
  void initState() {
    super.initState();
    // Screen tracking now handled automatically by FirebaseAnalyticsObserver

    Future.microtask(() async {
      final progress =
          Provider.of<ReadProgressProvider>(context, listen: false);
      progress.setCurrentBook(widget.bookId, widget.readTitle);
      progress.setTotalPages(widget.readSlides.length);
      await progress.loadProgress();
      final start = progress.currentPage.clamp(0, widget.readSlides.length - 1);
      _pageController.jumpToPage(start);
      _warmNextImages(start); // warm as soon as screen opens
    });
  }

  void _onPageChanged(int index) {
    final provider = Provider.of<ReadProgressProvider>(context, listen: false);
    provider.updatePage(index);
    _warmNextImages(index); // warm next pages’ content

    // Track book navigation
    trackBookNavigation(widget.bookId, widget.readTitle, 'page_turn',
        pageNumber: index + 1,
        progress: ((index + 1) / widget.readSlides.length * 100).round());
  }

  /// Download bytes for the next N images and precache (decode) them
  /// so when the user swipes, content appears instantly.
  void _warmNextImages(int current) {
    if (!mounted || widget.readSlides.isEmpty) return;

    final futures = <Future<void>>[];
    for (int i = 1; i <= _warmAhead; i++) {
      final idx = current + i;
      if (idx >= widget.readSlides.length) break;

      final slide = widget.readSlides[idx];
      final url = slide?.imageUrl ?? '';
      if (url.isEmpty) continue;

      final s3Service = S3Service();
      futures.add(
        s3Service.downloadBytes(url).then((bytes) {
          // Decode into Flutter image cache — no UI build required.
          final provider = MemoryImage(bytes);
          return precacheImage(provider, context);
        }).catchError((_) {
          // ignore warm-up failures
        }),
      );
    }

    // Run in background; don’t block UI:
    // ignore: unawaited_futures
    Future.wait(futures);
  }

  @override
  void dispose() {
    // Save user's reading progress before disposing
    final progressProvider = Provider.of<ReadProgressProvider>(context, listen: false);
    progressProvider.saveProgress();
    
    // Track when user stops reading this book
    endBookReading(widget.bookId, widget.readTitle);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final progressProvider = Provider.of<ReadProgressProvider>(context);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.readTitle),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
        body: widget.readSlides.isEmpty
            ? const Center(child: Text('لا توجد شرائح لهذا الكتاب.'))
            : Column(
                children: [
                  Expanded(
                    child: PageView.builder(
                      controller: _pageController,
                      itemCount: widget.readSlides.length,
                      onPageChanged: _onPageChanged,
                      // keeps neighbor render objects warm for smoother swipes
                      allowImplicitScrolling: true,
                      padEnds: false,
                      itemBuilder: (context, index) {
                        final slide = widget.readSlides[index];
                        return slide == null
                            ? const Center(child: Text('شريحة غير متوفرة'))
                            : BookContentPage(slide: slide);
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: progressProvider.currentPage ==
                            progressProvider.totalPages - 1
                        ? ElevatedButton(
                            onPressed: () async {
                              // Get the current user to mark book as finished
                              final userProvider = Provider.of<UserProvider>(context, listen: false);
                              final user = userProvider.user;
                              
                              if (user != null) {
                                // Mark the book as finished in the database
                                await ApiService.markBookAsFinished(
                                  user.id, 
                                  widget.bookId, 
                                  progressProvider.currentPage
                                );
                              }
                              
                              Navigator.pop(context);
                              progressProvider.loadProgress();
                            },
                            child: const Text('إنهاء'),
                          )
                        : LinearProgressIndicator(
                            value: progressProvider.totalPages > 1
                                ? progressProvider.currentPage /
                                    (progressProvider.totalPages - 1)
                                : 0.0,
                            minHeight: 10,
                            backgroundColor: Colors.grey[300],
                          ),
                  ),
                ],
              ),
      ),
    );
  }
}