import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reader_app/models/Slide.dart';
import 'package:reader_app/providers/book_progress_provider.dart';
import 'package:reader_app/providers/read_provider.dart';
import 'package:reader_app/widgets/API/api_service.dart';
import 'package:reader_app/widgets/slideshow/book_content_page.dart';

class BookContentScreen extends StatefulWidget {
  const BookContentScreen(
      {super.key, required this.readId, required this.readTitle});

  final String readId;
  final String readTitle;
  @override
  State<BookContentScreen> createState() => _BookContentScreenState();
}

class _BookContentScreenState extends State<BookContentScreen> {
  final PageController _pageController = PageController();
  Future<List<Slide?>>? _futureSlides;

  // @override
  // void initState() {
  //   super.initState();
  //   Future.microtask(() async {
  //     final progressProvider =
  //         Provider.of<BookProgressProvider>(context, listen: false);
  //     progressProvider.setTotalPages(bookPages.length);
  //     await progressProvider.loadProgress();
  //     _pageController.jumpToPage(progressProvider.currentPage);
  //   });
  // }
  // Start by getting the read slides from API services
  @override
  void initState() {
    super.initState();
    _futureSlides = ApiService.listSlidesByRead(widget.readId);
  }

  void _onPageChanged(int index) {
    final provider = Provider.of<BookProgressProvider>(context, listen: false);
    provider.updatePage(index);
  }

  @override
  Widget build(BuildContext context) {
    final progressProvider = Provider.of<BookProgressProvider>(context);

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
        body: FutureBuilder<List<Slide?>>(
          future: _futureSlides,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(
                child: Text('خطأ في تحميل المحتوى: ${snapshot.error}'),
              );
            } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Center(child: Text('لا توجد شرائح لهذا الكتاب.'));
            }

            final readSlides = snapshot.data!;
            progressProvider.setTotalPages(readSlides.length);

            return Column(
              children: [
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: readSlides.length,
                    onPageChanged: _onPageChanged,
                    itemBuilder: (context, index) {
                      return BookContentPage(slide: readSlides[index]);
                    },
                  ),
                ),
                Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: progressProvider.currentPage + 1 !=
                            progressProvider.totalPages
                        ? LinearProgressIndicator(
                            value: (progressProvider.currentPage + 1) /
                                progressProvider.totalPages,
                            minHeight: 10,
                            backgroundColor: Colors.grey[300],
                          )
                        : ElevatedButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: const Text('إنهاء'),
                          )),
              ],
            );
          },
        ),
      ),
    );
  }
}
