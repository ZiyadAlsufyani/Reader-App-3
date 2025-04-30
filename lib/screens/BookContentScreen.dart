import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reader_app/data/BookPageModel.dart';
import 'package:reader_app/providers/BookProgressProvider.dart';
import 'package:reader_app/widgets/slideshow/bookContentPage.dart';
import '../providers/book_provider.dart'; // your real provider

class BookContentScreen extends StatefulWidget {
  const BookContentScreen({Key? key}) : super(key: key);

  @override
  State<BookContentScreen> createState() => _BookContentScreenState();
}

class _BookContentScreenState extends State<BookContentScreen> {
  final PageController _pageController = PageController();

  final List<BookPageModel> bookPages = [
    BookPageModel(
      pageId: '1',
      bookId: 'book1',
      pageNumber: 1,
      originalText: "هذه صفحة الاختبار الأولى",
      summarizedText: "تلخيص الصفحة الأولى",
      generatedTitle: "الفصل الأول",
      titleImageUrl: 'assets/illustrations/introduction.png',
      createdAt: DateTime.now(),
    ),
    BookPageModel(
      pageId: '2',
      bookId: 'book1',
      pageNumber: 2,
      originalText: "هذه صفحة الاختبار الثانية",
      summarizedText: "تلخيص الصفحة الثانية",
      generatedTitle: "الفصل الثاني",
      titleImageUrl: 'assets/illustrations/introduction.png',
      createdAt: DateTime.now(),
    ),
  ];

  @override
  void initState() {
    super.initState();
    Future.microtask(() async {
      final progressProvider =
          Provider.of<BookProgressProvider>(context, listen: false);
      progressProvider.setTotalPages(bookPages.length);
      await progressProvider.loadProgress();
      _pageController.jumpToPage(progressProvider.currentPage);
    });
  }

  void _onPageChanged(int index) {
    final provider = Provider.of<BookProgressProvider>(context, listen: false);
    provider.updatePage(index);
  }

  @override
  Widget build(BuildContext context) {
    final bookProvider = Provider.of<BookProvider>(context);
    final progressProvider = Provider.of<BookProgressProvider>(context);

    final book = bookProvider.book;

    if (book == null) {
      return const Scaffold(
        body: Center(
          child: Text('لم يتم تحديد كتاب'),
        ),
      );
    }

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: Text(book.title),
          centerTitle: true,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
        body: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                reverse: true,
                itemCount: bookPages.length,
                onPageChanged: _onPageChanged,
                itemBuilder: (context, index) {
                  return BookContentPage(page: bookPages[index]);
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: progressProvider.totalPages > 0
                  ? LinearProgressIndicator(
                      value: (progressProvider.currentPage + 1) /
                          progressProvider.totalPages,
                      minHeight: 10,
                      backgroundColor: Colors.grey[300],
                    )
                  : const LinearProgressIndicator(
                      value: 0,
                      minHeight: 10,
                      backgroundColor: Colors.grey,
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
