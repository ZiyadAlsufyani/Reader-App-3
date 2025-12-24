import 'dart:typed_data';
import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:reader_app/Network/cache/cached_read.dart';
import 'package:reader_app/models/Read.dart';
import 'package:reader_app/screens/book_details_screen.dart';
import 'package:reader_app/widgets/common/bouncing_button.dart';
import 'package:reader_app/widgets/common/shimmer_loading.dart';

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
        authorName: widget.read.authorName,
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

  @override
  Widget build(BuildContext context) {
    return BouncingButton(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => BookDetailsScreen(read: widget.read),
          ),
        );
      },
      child: SizedBox(
        width: 140,
        height: 240,
        child: Card(
          margin: const EdgeInsets.only(right: 4, left: 4, bottom: 6),
          clipBehavior: Clip.antiAlias, // makes borderRadius clip children
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Thumbnail
              SizedBox(
                height: 180,
                width: double.infinity,
                child: s3Image != null
                    ? Image(
                        image: s3Image!.image,
                        fit: BoxFit.cover,
                      )
                    : const Center(
                        child: ShimmerLoading(
                          width: double.infinity,
                          height: 180,
                        ),
                      ),
              ),

              // Text area
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(8, 6, 8, 6),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 2),
                      Text(
                        widget.read.title,
                        style: Theme.of(context).textTheme.bodyMedium,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        widget.read.authorName,
                        style: Theme.of(context).textTheme.bodySmall,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
