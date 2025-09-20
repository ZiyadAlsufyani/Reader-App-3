import 'package:flutter/material.dart';
import 'package:reader_app/Network/API/S3_service.dart';

class BookCoverHeader extends StatefulWidget {
  final String author;
  final String title;
  final String imageUrl;
  final double rating;
  final int ratingCount;
  final String genre;
  final String year;
  final String pageCount;

  const BookCoverHeader({
    super.key,
    required this.author,
    required this.title,
    required this.imageUrl,
    required this.rating,
    required this.ratingCount,
    required this.genre,
    required this.year,
    required this.pageCount,
  });

  @override
  State<BookCoverHeader> createState() => _BookCoverHeaderState();
}

class _BookCoverHeaderState extends State<BookCoverHeader> {
  Image? s3Image;

  @override
  void initState() {
    super.initState();
    _loadImage();
  }

  Future<void> _loadImage() async {
    try {
      final media = await S3Service.downloadMedia(widget.imageUrl);
      if (mounted && media is Image) {
        setState(() {
          s3Image = media;
        });
      }
    } catch (e) {
      debugPrint('حدث خطأ: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black;
    final secondaryTextColor = isDark ? Colors.white70 : Colors.black54;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Book info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.title,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  widget.author,
                  style: TextStyle(
                    fontSize: 18,
                    color: secondaryTextColor,
                  ),
                ),
                SizedBox(height: 16),
                Row(
                  children: [
                    Text(
                      widget.rating.toString(),
                      style: TextStyle(
                        fontSize: 18,
                        color: textColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 4),
                    Icon(Icons.star, color: Colors.amber, size: 20),
                    SizedBox(width: 12),
                    Text('${widget.ratingCount} تقييم',
                        style: TextStyle(color: secondaryTextColor)),
                  ],
                ),
                SizedBox(height: 12),
                Row(
                  children: [
                    Text(widget.genre,
                        style: TextStyle(color: secondaryTextColor)),
                    SizedBox(width: 12),
                    Text(widget.year,
                        style: TextStyle(color: secondaryTextColor)),
                    SizedBox(width: 12),
                    Text('${widget.pageCount} صفحة',
                        style: TextStyle(color: secondaryTextColor)),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(width: 32),
          // Book image
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(28),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.15),
                  blurRadius: 16,
                  offset: Offset(0, 8),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(28),
              child: Container(
                width: 150,
                height: 190,
                color: Colors.grey[300],
                child: s3Image != null
                    ? Image(
                        image: s3Image!.image,
                        width: 150,
                        height: 190,
                        fit: BoxFit.cover,
                      )
                    : const Center(child: CircularProgressIndicator()),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
