import 'dart:typed_data';

import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:reader_app/Network/cache/cached_read.dart';
import 'package:reader_app/models/Read.dart';
import 'package:reader_app/screens/book_details_screen.dart';
import 'package:reader_app/Network/API/S3_service.dart';

class BookCard extends StatefulWidget {
  final Read read;

  const BookCard({super.key, required this.read});

  @override
  State<BookCard> createState() => _BookCardState();
}

class _BookCardState extends State<BookCard> {
  Image? s3Image;

  @override
  void initState() {
    super.initState();
    _loadImage();
  }

  Future<void> _loadImage() async {
    try {
      // 1. Check Hive cache for this book
      final box = Hive.box('readsBox');
      final cachedData = box.get(widget.read.id);

      if (cachedData != null) {
        final cached =
            CachedRead.fromJson(Map<String, dynamic>.from(cachedData));
        if (cached.thumbnailBytes != null) {
          setState(() {
            s3Image = Image.memory(cached.thumbnailBytes!, fit: BoxFit.cover);
          });
          return; // ✅ stop here, we already have the image
        }
      }

      // 2. Otherwise, download from S3
      final result = await Amplify.Storage.downloadData(
        path: StoragePath.fromString(widget.read.thumbnailUrl),
      ).result;

      final bytes = Uint8List.fromList(result.bytes);

      // 3. Save into Hive
      final updated = CachedRead(
        id: widget.read.id,
        title: widget.read.title,
        description: widget.read.description ?? '',
        thumbnailUrl: widget.read.thumbnailUrl,
        authorName: widget.read.AuthorName,
        thumbnailBytes: bytes,
      );
      await box.put(widget.read.id, updated.toJson());

      // 4. Update UI
      if (mounted) {
        setState(() {
          s3Image = Image.memory(bytes, fit: BoxFit.cover);
        });
      }
    } catch (e) {
      debugPrint('Thumbnail error: $e');
    }
  }
  // @override
  // void initState() {
  //   super.initState();

  //   // Debug print to check if key is passed
  //   debugPrint('S3 key received: ${widget.read.thumbnailUrl}');
  //   // Load image from S3 using the provided URL and set it to the state
  //   _loadImage();
  // }

  // Future<void> _loadImage() async {
  //   try {
  //     if (widget.read.thumbnailUrl.isEmpty) {
  //       debugPrint('Empty thumbnail URL');
  //       return;
  //     }
  //     final media = await S3Service.downloadMedia(widget.read.thumbnailUrl);
  //     if (mounted && media is Image) {
  //       setState(() {
  //         s3Image = media;
  //       });
  //     }
  //   } catch (e) {
  //     debugPrint('حدث خطأ: $e');
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      // Navigate to book details page when tapped and pass the book object
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => BookDetailsScreen(read: widget.read),
          ),
        );
      },
      // Book card container with shadow and rounded corners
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
          borderRadius: BorderRadius.circular(16),
        ),
        // Card content with the read image and text
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // read Image
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
              // read cover
              child: SizedBox(
                height: 180,
                width: double.infinity,
                child: s3Image != null
                    ? FittedBox(
                        fit: BoxFit.fill,
                        clipBehavior: Clip.hardEdge,
                        child: SizedBox(
                          child: s3Image,
                        ),
                      )
                    // Placeholder icon if image is not available
                    : const Center(
                        child: Icon(
                          Icons.image,
                          size: 40,
                        ),
                      ),
              ),
            ),
            // Text content author and title
            Expanded(
              // Padding around the text content
              child: Padding(
                padding: const EdgeInsets.fromLTRB(8, 6, 8, 6),
                // Column to stack the title and author name
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Add some space between image and title
                        const SizedBox(height: 2),
                        // Book title
                        Text(
                          widget.read.title,
                          style: Theme.of(context).textTheme.bodyMedium,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        // Add some space between title and author
                        const SizedBox(height: 2),
                        // Author name
                        Text(
                          widget.read.AuthorName,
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
