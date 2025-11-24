import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reader_app/providers/library_provider.dart';
import 'package:reader_app/providers/user_provider.dart';
import 'package:reader_app/models/UserBookProgress.dart';
import 'package:reader_app/models/Read.dart';
import 'package:reader_app/models/Slide.dart';
import 'package:reader_app/Network/API/api_service.dart';
import 'package:reader_app/Network/API/S3_service.dart';
import 'package:reader_app/screens/book_content_screen.dart';

class FinishedBooksScreen extends StatefulWidget {
  const FinishedBooksScreen({super.key});

  @override
  State<FinishedBooksScreen> createState() => _FinishedBooksScreenState();
}

class _FinishedBooksScreenState extends State<FinishedBooksScreen> {
  Map<String, Read?> _booksCache = {};
  Map<String, ImageProvider?> _imageCache = {};
  bool _isLoadingBooks = false;

  @override
  void initState() {
    super.initState();
    _loadBookDetails();
  }

  Future<void> _loadBookDetails() async {
    setState(() => _isLoadingBooks = true);

    final libraryProvider =
        Provider.of<LibraryProvider>(context, listen: false);
    final finishedBooks = libraryProvider.finishedBooks;

    for (final progress in finishedBooks) {
      if (progress.bookId.isNotEmpty &&
          !_booksCache.containsKey(progress.bookId)) {
        try {
          final read = await ApiService.getReadById(progress.bookId);
          if (read != null) {
            _booksCache[progress.bookId] = read;
            // Load thumbnail image
            final imageProvider =
                await S3Service().imageProvider(read.thumbnailUrl);
            _imageCache[progress.bookId] = imageProvider;
          }
        } catch (e) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('حدث خطأ ${progress.bookId}: $e')),
            );
          }
        }
      }
    }

    if (mounted) {
      setState(() => _isLoadingBooks = false);
    }
  }

  Future<void> _refreshData() async {
    final user = Provider.of<UserProvider>(context, listen: false).user;
    if (user != null) {
      await Provider.of<LibraryProvider>(context, listen: false)
          .fetchData(user.id);
      await _loadBookDetails();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الكتب المكتملة'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _refreshData,
          ),
        ],
      ),
      body: Consumer<LibraryProvider>(
        builder: (context, libraryProvider, child) {
          if (libraryProvider.isLoading || _isLoadingBooks) {
            return const Center(child: CircularProgressIndicator());
          }

          final finishedBooks = libraryProvider.finishedBooks;

          if (finishedBooks.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.check_circle_outline,
                      size: 64, color: Colors.grey),
                  SizedBox(height: 16),
                  Text(
                    'لاتوجد كتب مكتملة',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'عند إكمال قراءة الكتب، ستظهر هنا',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: _refreshData,
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: finishedBooks.length,
              itemBuilder: (context, index) {
                final progress = finishedBooks[index];

                final book = _booksCache[progress.bookId];
                final imageProvider = _imageCache[progress.bookId];

                return _FinishedBookCard(
                  progress: progress,
                  book: book,
                  imageProvider: imageProvider,
                  onTap: () => _navigateToBook(progress),
                );
              },
            ),
          );
        },
      ),
    );
  }

  Future<void> _navigateToBook(UserBookProgress progress) async {
    try {
      // Get the full book details with slides
      final book = _booksCache[progress.bookId];
      if (book == null) return;

      final slides = await ApiService.listSlidesByRead(progress.bookId);
      final bookWithSlides =
          book.copyWith(slides: slides.whereType<Slide>().toList());

      if (mounted) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => BookContentScreen(
              readSlides: bookWithSlides.slides ?? [],
              readTitle: bookWithSlides.title,
              bookId: bookWithSlides.id,
            ),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('حدث خطأ اثناء فتح الكتاب: $e')),
        );
      }
    }
  }
}

class _FinishedBookCard extends StatelessWidget {
  final UserBookProgress progress;
  final Read? book;
  final ImageProvider? imageProvider;
  final VoidCallback onTap;

  const _FinishedBookCard({
    required this.progress,
    required this.book,
    required this.imageProvider,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final displayTitle = book?.title ?? 'كتاب غير معروف';
    final displayAuthor = book?.authorName ?? '';

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: book != null ? onTap : null,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Book thumbnail
              Container(
                width: 60,
                height: 80,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  image: imageProvider != null
                      ? DecorationImage(
                          image: imageProvider!, fit: BoxFit.cover)
                      : null,
                  color: Colors.grey.shade200,
                ),
                child: imageProvider == null ? const Icon(Icons.book) : null,
              ),
              const SizedBox(width: 16),
              // Book details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      displayTitle,
                      style: Theme.of(context).textTheme.titleMedium,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (displayAuthor.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        'من $displayAuthor',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.check_circle, size: 16, color: Colors.green),
                        const SizedBox(width: 4),
                        Text(
                          'مكملة',
                          style: TextStyle(color: Colors.green, fontSize: 12),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // Arrow indicator
              const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}
