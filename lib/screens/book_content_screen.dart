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
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reader_app/Network/API/S3_service.dart';
import 'package:reader_app/Network/cache/Slidshow_Cashing.dart';
import 'package:reader_app/models/Slide.dart';
import 'package:reader_app/providers/read_progress_provider.dart';
import 'package:reader_app/widgets/common/ImageFetchTypes.dart';
import 'package:reader_app/widgets/slideshow/book_content_page.dart';

// ADDED: cache + s3 adapter + shared types (non-UI)


class BookContentScreen extends StatefulWidget {
  const BookContentScreen({
    super.key,
    required this.readSlides,
    required this.readTitle,
  });

  final List<Slide?> readSlides;
  final String readTitle;

  @override
  State<BookContentScreen> createState() => _BookContentScreenState();
}

class _BookContentScreenState extends State<BookContentScreen> {
  final PageController _pageController = PageController();

  // ADDED: slideshow cache shared by all pages
  late final SlideshowCaching cache;

  // ADDED: non-null slides and urls for convenience
  late final List<Slide> _slides;
  late final List<String> _urls;

  @override
  void initState() {
    super.initState();

    // Build non-null slide list once
    _slides = widget.readSlides.whereType<Slide>().toList(growable: false);
    _urls = _slides.map((s) => s.imageUrl).toList(growable: false);

    // Keep your existing progress setup and jump-to-page
    Future.microtask(() async {
      final progressProvider =
          Provider.of<ReadProgressProvider>(context, listen: false);
      progressProvider.setTotalPages(_slides.length);
      await progressProvider.loadProgress();
      if (mounted) {
        _pageController.jumpToPage(progressProvider.currentPage);
      }
    });

    // ADDED: create cache once and (optionally) warm up first pages
    Future.microtask(() async {
      // Use a stable ID for the book cache dir.
      // If you have access to Read.id on your Slide, prefer that; fallback to title.
      final String bookId = _slides.isNotEmpty
          ? (_slides.first.read?.modelIdentifier.serializeAsString() ??
              'book-${widget.readTitle}')
          : 'book-${widget.readTitle}';

      cache = SlideshowCaching(fetcher: S3ImageFetcher());
      await cache.init(bookId: bookId);

      if (_urls.isNotEmpty) {
        // Warm up medium images for first few pages (no UI changes)
        cache.prefetchAround(
          slides: _urls,
          currentIndex: 0,
          imagesAhead: 6,
          imagesBehind: 0,
          size: SizeHint.medium,
        );
      }

      if (mounted) setState(() {});
    });
  }

  void _onPageChanged(int index) {
    // Keep your existing progress update
    final provider = Provider.of<ReadProgressProvider>(context, listen: false);
    provider.updatePage(index);

    // ADDED: prefetch around current page (no UI changes)
    if (_urls.isNotEmpty) {
      cache.prefetchAround(
        slides: _urls,
        currentIndex: index,
        imagesAhead: 6, // tune if needed
        imagesBehind: 5,
        size: SizeHint.medium,
      );
    }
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
        body: _slides.isEmpty
            ? const Center(child: Text('لا توجد شرائح لهذا الكتاب.'))
            : Column(
                children: [
                  Expanded(
                    child: PageView.builder(
                      controller: _pageController,
                      itemCount: _slides.length,
                      onPageChanged: _onPageChanged,
                      itemBuilder: (context, index) {
                        final slide = _slides[index];
                        // ADDED: pass cache to the page (no visual change)
                        return BookContentPage(
                          slide: slide,
                          cache: cache,
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: progressProvider.currentPage ==
                            progressProvider.totalPages - 1
                        ? ElevatedButton(
                            onPressed: () {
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
