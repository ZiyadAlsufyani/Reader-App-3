import 'package:flutter/material.dart';
import 'package:reader_app/Network/API/s3_service.dart';

class BookCoverHeader extends StatefulWidget {
  final String author;
  final String title;
  final String imageUrl;
  final double? rating;
  final int? ratingCount;
  final String? genre;
  final String? year;
  final String? pageCount;

  const BookCoverHeader({
    super.key,
    required this.author,
    required this.title,
    required this.imageUrl,
    this.rating,
    this.ratingCount,
    this.genre,
    this.year,
    this.pageCount,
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
    final screenHeight = MediaQuery.of(context).size.height;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          // Book cover image
          SizedBox(
            height: screenHeight * 0.3,
            width: 180,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child:
                  s3Image ?? const Center(child: CircularProgressIndicator()),
            ),
          ),
          const SizedBox(height: 16),
          // Book title
          Text(
            widget.title,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          // Author name
          Text(
            'بواسطة ${widget.author}',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color:
                      Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          // Rating and additional info
          if (widget.rating != null) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  children: List.generate(
                    5,
                    (i) => Icon(
                      Icons.star,
                      color: i < (widget.rating?.floor() ?? 0)
                          ? Colors.amber
                          : Theme.of(context).disabledColor,
                      size: 20,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  '${widget.rating}',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                if (widget.ratingCount != null) ...[
                  Text(
                    ' (${widget.ratingCount})',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context)
                              .colorScheme
                              .onSurface
                              .withOpacity(0.6),
                        ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 12),
          ],
          // Additional book info
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (widget.genre != null) ...[
                _InfoChip(label: widget.genre!),
                const SizedBox(width: 8),
              ],
              if (widget.year != null) ...[
                _InfoChip(label: widget.year!),
                const SizedBox(width: 8),
              ],
              if (widget.pageCount != null) ...[
                _InfoChip(label: '${widget.pageCount} صفحة'),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

// Helper widget for info chips
class _InfoChip extends StatelessWidget {
  final String label;

  const _InfoChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Theme.of(context).colorScheme.primary.withOpacity(0.3),
        ),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.w500,
            ),
      ),
    );
  }
}
