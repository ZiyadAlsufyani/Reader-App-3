import 'package:flutter/material.dart';
import 'package:reader_app/widgets/API/S3_service.dart';

class BookCard extends StatefulWidget {
  final String imagePath;
  final String category;
  final String title;
  final String author;

  const BookCard({
    super.key,
    required this.imagePath,
    required this.category,
    required this.title,
    required this.author,
  });

  @override
  _BookCardState createState() => _BookCardState();
}

class _BookCardState extends State<BookCard> {
  late Future<Image> image;

  // @override
  // void initState() {
  //   super.initState();
  //   image = S3Service.downloadImage(widget.imagePath);
  // }

  @override
  Widget build(BuildContext context) {
    return Container(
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
            child: Image.network(
              widget.imagePath,
              height: 140, // ✅ Enough room, not too tall
              width: double.infinity,
              fit: BoxFit.cover,
              alignment: Alignment.topCenter,
            ),
          ),

          // Text content
          Expanded(
            // ✅ This takes remaining space safely
            child: Padding(
              padding: const EdgeInsets.fromLTRB(8, 6, 8, 6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween, // ✅ EVEN layout
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.category,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        widget.title,
                        style: Theme.of(context).textTheme.bodyMedium,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        widget.author,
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
    );
  }
}
