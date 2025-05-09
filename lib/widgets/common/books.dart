import 'package:flutter/material.dart';
import 'package:reader_app/models/Read.dart';
import 'package:reader_app/core/constants/constants.dart';
import 'package:reader_app/widgets/API/S3_service.dart';

class BookCard extends StatefulWidget {
  final Read book;

  const BookCard({super.key, required this.book});

  @override
  State<BookCard> createState() => _BookCardState();
}

class _BookCardState extends State<BookCard> {
  Image? s3Image;

  @override
  void initState() {
    super.initState();

    // 🔍 Debug print to check if key is passed
    debugPrint('🔑 S3 key received: ${widget.book.thumbnailUrl}');

    _loadImage();
  }

  Future<void> _loadImage() async {
    try {
      if (widget.book.thumbnailUrl.isEmpty) {
        debugPrint('⚠️ Empty thumbnail URL');
        return;
      }

      final image = await downloadImage(widget.book.thumbnailUrl);
      if (mounted) {
        setState(() {
          s3Image = image;
        });
      }
    } catch (e) {
      debugPrint('❌ Error loading image: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.pushNamed(
          context,
          '/book-details',
          arguments: widget.book,
        );
      },
      child: Container(
        width: 140,
        height: 260,
        margin: const EdgeInsets.only(right: 4, left: 4, bottom: 6),
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: const Color.fromARGB(50, 0, 0, 0),
              blurRadius: 2,
              offset: const Offset(0, 4),
            ),
          ],
          color: Theme.of(context).colorScheme.primary,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Book Image
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(14),
                topRight: Radius.circular(14),
              ),
              child: SizedBox(
                height: 140,
                width: double.infinity,
                child: s3Image ??
                    const Center(
                      child: CircularProgressIndicator(),
                    ),
              ),
            ),

            // Text content
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(8, 6, 8, 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 2),
                        Text(
                          widget.book.title,
                          style: Theme.of(context).textTheme.bodyMedium,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          widget.book.AuthorName ?? 'مجهول',
                          style: Theme.of(context).textTheme.bodySmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
