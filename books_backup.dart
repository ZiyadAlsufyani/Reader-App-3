// import 'dart:typed_data';

// import 'package:amplify_flutter/amplify_flutter.dart';
// import 'package:flutter/material.dart';
// import 'package:hive/hive.dart';
// import 'package:reader_app/Network/cache/cached_read.dart';
// import 'package:reader_app/models/Read.dart';
// import 'package:reader_app/screens/book_details_screen.dart';

// class BookCard extends StatefulWidget {
//   final Read read;

//   const BookCard({super.key, required this.read});

//   @override
//   State<BookCard> createState() => _BookCardState();
// }

// class _BookCardState extends State<BookCard> {
//   Image? s3Image;

//   @override
//   void initState() {
//     super.initState();
//     _loadImage();
//   }

//   Future<void> _loadImage() async {
//     try {
//       // 1. Check Hive cache for this book
//       final box = Hive.box('readsBox');
//       final cachedData = box.get(widget.read.id);

//       if (cachedData != null) {
//         final cached =
//             CachedRead.fromJson(Map<String, dynamic>.from(cachedData));
//         if (cached.thumbnailBytes != null) {
//           setState(() {
//             s3Image = Image.memory(cached.thumbnailBytes!, fit: BoxFit.cover);
//           });
//           return; // ✅ stop here, we already have the image
//         }
//       }

//       // 2. Otherwise, download from S3
//       final result = await Amplify.Storage.downloadData(
//         path: StoragePath.fromString(widget.read.thumbnailUrl),
//       ).result;

//       final bytes = Uint8List.fromList(result.bytes);

//       // 3. Save into Hive
//       final updated = CachedRead(
//         id: widget.read.id,
//         title: widget.read.title,
//         description: widget.read.description ?? '',
//         thumbnailUrl: widget.read.thumbnailUrl,
//         authorName: widget.read.authorName,
//         thumbnailBytes: bytes,
//       );
//       await box.put(widget.read.id, updated.toJson());

//       // 4. Update UI
//       if (mounted) {
//         setState(() {
//           s3Image = Image.memory(bytes, fit: BoxFit.cover);
//         });
//       }
//     } catch (e) {
//       debugPrint('Thumbnail error: $e');
//     }
//   }
//   // @override
//   // void initState() {
//   //   super.initState();

//   //   // Debug print to check if key is passed
//   //   debugPrint('S3 key received: ${widget.read.thumbnailUrl}');
//   //   // Load image from S3 using the provided URL and set it to the state
//   //   _loadImage();
//   // }

//   // Future<void> _loadImage() async {
//   //   try {
//   //     if (widget.read.thumbnailUrl.isEmpty) {
//   //       debugPrint('Empty thumbnail URL');
//   //       return;
//   //     }
//   //     final media = await S3Service.downloadMedia(widget.read.thumbnailUrl);
//   //     if (mounted && media is Image) {
//   //       setState(() {
//   //         s3Image = media;
//   //       });
//   //     }
//   //   } catch (e) {
//   //     debugPrint('حدث خطأ: $e');
//   //   }
//   // }

//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       // Navigate to book details page when tapped and pass the book object
//       onTap: () {
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (context) => BookDetailsScreen(read: widget.read),
//           ),
//         );
//       },
//       // Book card container with shadow and rounded corners
//       child: Container(
//         width: 140,
//         height: 260,
//         margin: const EdgeInsets.only(right: 4, left: 4, bottom: 6),
//         decoration: BoxDecoration(
//           boxShadow: [
//             BoxShadow(
//               color: const Color.fromARGB(50, 0, 0, 0),
//               blurRadius: 2,
//               offset: const Offset(0, 4),
//             ),
//           ],
//           color: Theme.of(context).colorScheme.primary,
//           borderRadius: BorderRadius.circular(16),
//         ),
//         // Card content with the read image and text
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // read Image
//             ClipRRect(
//               borderRadius: const BorderRadius.only(
//                 topLeft: Radius.circular(16),
//                 topRight: Radius.circular(16),
//               ),
//               // read cover
//               child: SizedBox(
//                 height: 180,
//                 width: double.infinity,
//                 child: s3Image != null
//                     ? FittedBox(
//                         fit: BoxFit.fill,
//                         clipBehavior: Clip.hardEdge,
//                         child: SizedBox(
//                           child: s3Image,
//                         ),
//                       )
//                     // Placeholder icon if image is not available
//                     : const Center(
//                         child: Icon(
//                           Icons.image,
//                           size: 40,
//                         ),
//                       ),
//               ),
//             ),
//             // Text content author and title
//             Expanded(
//               // Padding around the text content
//               child: Padding(
//                 padding: const EdgeInsets.fromLTRB(8, 6, 8, 6),
//                 // Column to stack the title and author name
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         // Add some space between image and title
//                         const SizedBox(height: 2),
//                         // Book title
//                         Text(
//                           widget.read.title,
//                           style: Theme.of(context).textTheme.bodyMedium,
//                           maxLines: 1,
//                           overflow: TextOverflow.ellipsis,
//                         ),
//                         // Add some space between title and author
//                         const SizedBox(height: 2),
//                         // Author name
//                         Text(
//                           widget.read.authorName,
//                           style: Theme.of(context).textTheme.bodySmall,
//                           maxLines: 1,
//                           overflow: TextOverflow.ellipsis,
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:amplify_storage_s3/amplify_storage_s3.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:reader_app/models/Read.dart';
import 'package:reader_app/screens/book_details_screen.dart';

class BookCard extends StatefulWidget {
  final Read read;

  const BookCard({super.key, required this.read});

  @override
  State<BookCard> createState() => _BookCardState();
}

class _BookCardState extends State<BookCard> {
  late Future<String> _imageUrlFuture;

  @override
  void initState() {
    super.initState();
    _imageUrlFuture = _getSecureUrl(widget.read.thumbnailUrl);
  }

  Future<String> _getSecureUrl(String key) async {
    if (key.isEmpty) return "";
    if (key.startsWith('http')) return key;

    try {
      final result = await Amplify.Storage.getUrl(
        path: StoragePath.fromString(key),
        options: const StorageGetUrlOptions(
          pluginOptions: S3GetUrlPluginOptions(
            validateObjectExistence: false,
            expiresIn: Duration(days: 1),
          ),
        ),
      ).result;
      return result.url.toString();
    } catch (e) {
      return "";
    }
  }

  @override
  Widget build(BuildContext context) {
    // 🚀 OPTIMIZATION 1: RepaintBoundary
    // This tells the GPU to cache the "painting" of this card.
    // When scrolling, it just moves the cached pixels instead of redrawing shadows/clips.
    return RepaintBoundary(
      child: Card(
        elevation: 0,
        color: Theme.of(context).colorScheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: Colors.grey.withOpacity(0.2)),
        ),
        clipBehavior: Clip.antiAlias,
        margin: const EdgeInsets.only(right: 4, left: 4, bottom: 6),
        child: InkWell(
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
            height: 260,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // --- IMAGE SECTION ---
                SizedBox(
                  height: 180,
                  width: double.infinity,
                  child: FutureBuilder<String>(
                    future: _imageUrlFuture,
                    builder: (context, snapshot) {
                      if (snapshot.hasData && snapshot.data!.isNotEmpty) {
                        return CachedNetworkImage(
                          imageUrl: snapshot.data!,
                          fit: BoxFit.cover,
                          // 🚀 OPTIMIZATION 2: Reduce memory size slightly more
                          // 200px is closer to the actual 140px display size
                          memCacheWidth: 200,
                          placeholder: (context, url) =>
                              Container(color: Colors.grey[100]),
                          errorWidget: (context, url, error) => const Center(
                            child: Icon(Icons.image_not_supported,
                                color: Colors.grey),
                          ),
                        );
                      }
                      return Container(color: Colors.grey[100]);
                    },
                  ),
                ),

                // --- TEXT SECTION ---
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(10, 8, 10, 6),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.read.title,
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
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
      ),
    );
  }
}
