import 'package:flutter/material.dart';
import 'package:reader_app/models/Read.dart';
import 'package:reader_app/widgets/slideshow/book_cover_header.dart';
import 'package:reader_app/widgets/slideshow/book_info_card.dart';
import 'package:reader_app/widgets/slideshow/read_button.dart';

class BookDetailsScreen extends StatefulWidget {
  final Read read;

  const BookDetailsScreen({super.key, required this.read});

  @override
  State<BookDetailsScreen> createState() => _BookDetailsScreenState();
}

class _BookDetailsScreenState extends State<BookDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Column(
          children: [
            Expanded(
              child: ListView(
                children: [
                  // show the cover header with image, title, author
                  BookCoverHeader(
                    author: widget.read.AuthorName,
                    title: widget.read.title,
                    imageUrl: widget.read.thumbnailUrl,
                  ),
                  const SizedBox(height: 24),
                  // Show description
                  BookDescriptionCard(description: widget.read.description),
                  const SizedBox(height: 24),
                ],
              ),
            ),
            // Show read button
            Padding(
              padding: const EdgeInsets.all(16),
              child: ReadButton(
                readId: widget.read.id,
                readTitle: widget.read.title,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
