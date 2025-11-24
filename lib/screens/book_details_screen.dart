import 'package:flutter/material.dart';
import 'package:reader_app/models/Read.dart';
import 'package:reader_app/models/Slide.dart';
import 'package:reader_app/screens/book_content_screen.dart';
import 'package:reader_app/Network/API/api_service.dart';
import 'package:reader_app/widgets/slideshow/book_cover_header.dart';
import 'package:reader_app/services/book_analytics_mixin.dart';
import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:amplify_auth_cognito/amplify_auth_cognito.dart';

class BookDetailsScreen extends StatefulWidget {
  final Read read;

  const BookDetailsScreen({super.key, required this.read});

  @override
  State<BookDetailsScreen> createState() => _BookDetailsScreenState();
}

class _BookDetailsScreenState extends State<BookDetailsScreen>
    with BookAnalyticsMixin {
  List<Slide?> readSlides = [];
  bool _isLoading = false;
  bool _isCheckingProgress = false;
  bool _isSaving = false;
  bool _isSaved = false;
  int? _lastReadPage;
  int? _totalPages;

  @override
  void initState() {
    super.initState();
    _checkUserProgress();
  }

  void _checkUserProgress() async {
    setState(() {
      _isCheckingProgress = true;
    });

    try {
      // Get slides to know total pages
      final slides = await ApiService.listSlidesByRead(widget.read.id);
      readSlides = slides.whereType<Slide>().toList();
      final slideCount = readSlides.length;

      // Get user's progress for this book
      final cognitoPlugin =
          Amplify.Auth.getPlugin(AmplifyAuthCognito.pluginKey);
      final currentUser = await cognitoPlugin.getCurrentUser();
      final userId = currentUser.userId;

      final progress =
          await ApiService.getProgressByUserAndBook(userId, widget.read.id);

      setState(() {
        _totalPages = slideCount;
        _lastReadPage = progress?.lastSlideNumber;
        _isSaved = progress?.isSaved ?? false;
        _isCheckingProgress = false;
      });
    } catch (e) {
      setState(() {
        _isCheckingProgress = false;
      });
      safePrint('Error checking progress: $e');
    }
  }

  void _toggleSaveBook() async {
    setState(() {
      _isSaving = true;
    });

    try {
      final cognitoPlugin =
          Amplify.Auth.getPlugin(AmplifyAuthCognito.pluginKey);
      final currentUser = await cognitoPlugin.getCurrentUser();
      final userId = currentUser.userId;

      final newSavedStatus = !_isSaved;

      final result = await ApiService.toggleBookSaved(
          userId, widget.read.id, newSavedStatus,
          lastSlideNumber: _lastReadPage);

      if (result != null) {
        setState(() {
          _isSaved = newSavedStatus;
          _isSaving = false;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content:
                Text(newSavedStatus ? 'تم حفظ الكتاب' : 'تم إلغاء حفظ الكتاب'),
            duration: const Duration(seconds: 2),
          ),
        );
      } else {
        setState(() {
          _isSaving = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('حدث خطأ أثناء حفظ الكتاب'),
            duration: Duration(seconds: 2),
          ),
        );
      }
    } catch (e) {
      setState(() {
        _isSaving = false;
      });
      safePrint('Error toggling save status: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('حدث خطأ أثناء حفظ الكتاب'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  void _getSlides() async {
    setState(() {
      _isLoading = true;
    });

    try {
      // Use cached slides if we already fetched them during progress check
      if (readSlides.isEmpty) {
        readSlides = (await ApiService.listSlidesByRead(widget.read.id))
            .whereType<Slide>()
            .toList();
      }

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
                    // Save button
                    IconButton(
                      icon: _isSaving
                          ? SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor:
                                    AlwaysStoppedAnimation<Color>(textColor),
                              ),
                            )
                          : Icon(
                              _isSaved ? Icons.bookmark : Icons.bookmark_border,
                              color: _isSaved ? Colors.blue : textColor,
                            ),
                      onPressed: _isSaving ? null : _toggleSaveBook,
                    ),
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
                child: Column(
                  children: [
                    // Progress indicator if user has read this book before
                    if (_lastReadPage != null &&
                        _totalPages != null &&
                        _totalPages! > 0)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'التقدم: ${((_lastReadPage! + 1) / _totalPages! * 100).round()}%',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: secondaryTextColor,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Text(
                                  'صفحة ${_lastReadPage! + 1} من $_totalPages',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: secondaryTextColor,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            LinearProgressIndicator(
                              value: (_lastReadPage! + 1) / _totalPages!,
                              backgroundColor: Colors.grey[300],
                              valueColor:
                                  AlwaysStoppedAnimation<Color>(accentColor),
                              minHeight: 4,
                            ),
                          ],
                        ),
                      ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 50),
                        backgroundColor: accentColor,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: (_isLoading || _isCheckingProgress)
                          ? null
                          : _getSlides,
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
                          : _isCheckingProgress
                              ? const Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SizedBox(
                                      width: 18,
                                      height: 18,
                                      child: CircularProgressIndicator(
                                          color: Colors.white, strokeWidth: 2),
                                    ),
                                    SizedBox(width: 8),
                                    Text('جاري فحص التقدم...',
                                        style: TextStyle(
                                            color: Colors.white, fontSize: 16)),
                                  ],
                                )
                              : Text(
                                  _lastReadPage != null
                                      ? 'متابعة القراءة'
                                      : 'ابدأ القراءة',
                                  style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold),
                                ),
                    ),
                  ],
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
