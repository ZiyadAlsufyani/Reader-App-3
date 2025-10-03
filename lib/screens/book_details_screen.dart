import 'package:flutter/material.dart';
import 'package:reader_app/models/Read.dart';
import 'package:reader_app/models/Slide.dart';
import 'package:reader_app/screens/book_content_screen.dart';
import 'package:reader_app/Network/API/api_service.dart';
import 'package:reader_app/widgets/slideshow/book_cover_header.dart';
// import 'package:reader_app/services/screen_analytics_mixin.dart'; // No longer needed with FirebaseAnalyticsObserver
import 'package:reader_app/services/book_analytics_mixin.dart';

class BookDetailsScreen extends StatefulWidget {
  final Read read;

  const BookDetailsScreen({super.key, required this.read});

  @override
  State<BookDetailsScreen> createState() => _BookDetailsScreenState();
}

class _BookDetailsScreenState extends State<BookDetailsScreen> with BookAnalyticsMixin {
  late List<Slide?> readSlides;
  bool _isLoading = false;

  void _getSlides() async {
    setState(() {
      _isLoading = true;
    });

    try {
      readSlides = (await ApiService.listSlidesByRead(widget.read.id))
          .whereType<Slide>()
          .toList();

      setState(() {
        _isLoading = false;
      });
      
      // Track that user started reading this book
      startBookReading(widget.read.id, widget.read.title);
      
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => BookContentScreen(
            readSlides: readSlides,
            readTitle: widget.read.title,
            bookId: widget.read.id,
          ),
        ),
      );
    } catch (error) {
      setState(() {
        _isLoading = false;
      });

      // Handle errors (e.g., show a snackbar or dialog)
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to load slides: $error')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black;
    final secondaryTextColor = isDark ? Colors.white70 : Colors.black54;
    final bgColor = isDark ? const Color(0xFF181A20) : const Color(0xFFF8F9FB);
    final accentColor = const Color(0xFF3867FF);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: bgColor,
        body: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  children: [
                    // Back button
                    IconButton(
                      icon: Icon(Icons.arrow_forward_ios, color: textColor),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                    const Spacer(),
                    // Heart
                    IconButton(
                      icon: Icon(Icons.favorite_border, color: textColor),
                      onPressed: () {},
                    ),
                    // 3 dots (vertical)
                    IconButton(
                      icon: Icon(Icons.more_vert, color: textColor),
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView(
                  padding: EdgeInsets.zero,
                  children: [
                    BookCoverHeader(
                      author: widget.read.authorName,
                      title: widget.read.title,
                      imageUrl: widget.read.thumbnailUrl,
                      rating: 4.5,
                      ratingCount: 1248,
                      genre: 'خيال',
                      year: '2020',
                      pageCount: '288',
                    ),
                    const SizedBox(height: 24),
                    // Description
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('الوصف',
                              style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: textColor)),
                          const SizedBox(height: 8),
                          Text(
                            (widget.read.description != null &&
                                    widget.read.description!.trim().isNotEmpty)
                                ? widget.read.description!
                                : 'لا يوجد وصف لهذا الكتاب',
                            style: TextStyle(
                                fontSize: 16, color: secondaryTextColor),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    // Reader reviews (static for now)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text('تقييمات القراء',
                          style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: textColor)),
                    ),
                    const SizedBox(height: 12),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        children: [
                          _ReviewCard(
                            name: 'أسامة النهاري',
                            rating: 5,
                            review:
                                'رائع تماماً! هذا الكتاب غير منظوري عن خيارات الحياة.',
                            timeAgo: 'منذ يومين',
                          ),
                          const SizedBox(height: 12),
                          _ReviewCard(
                            name: 'مشعل الفيفي',
                            rating: 4,
                            review:
                                'قراءة مثيرة للتفكير تبقى معك طويلاً بعد الانتهاء.',
                            timeAgo: 'منذ أسبوع',
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
              // Read button
              Padding(
                padding: const EdgeInsets.all(16),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
                    backgroundColor: accentColor,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: _isLoading ? null : _getSlides,
                  child: _isLoading
                      ? const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(
                                  color: Colors.white, strokeWidth: 2),
                            ),
                            SizedBox(width: 12),
                            Text('جاري تجهيز الكتاب...',
                                style: TextStyle(color: Colors.white)),
                          ],
                        )
                      : const Text('ابدأ القراءة',
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Top-level widget for review card
class _ReviewCard extends StatelessWidget {
  final String name;
  final int rating;
  final String review;
  final String timeAgo;

  const _ReviewCard({
    required this.name,
    required this.rating,
    required this.review,
    required this.timeAgo,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final cardColor = isDark ? const Color(0xFF22242A) : Colors.white;
    final textColor = isDark ? Colors.white : Colors.black;
    final secondaryTextColor = isDark ? Colors.white70 : Colors.black54;

    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          if (!isDark)
            const BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Row(
                children: List.generate(
                  5,
                  (i) => Icon(
                    Icons.star,
                    color: i < rating ? Colors.amber : Colors.grey[300],
                    size: 20,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            name,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: textColor,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            review,
            style: TextStyle(fontSize: 15, color: secondaryTextColor),
          ),
          const SizedBox(height: 8),
          Text(
            timeAgo,
            style: TextStyle(fontSize: 13, color: secondaryTextColor),
          ),
        ],
      ),
    );
  }
}
