import 'package:flutter/material.dart';
import 'package:reader_app/models/Read.dart';
import 'package:reader_app/widgets/bookDetails/book_cover_header.dart';
import 'package:reader_app/widgets/bookDetails/book_info_card.dart';
import 'package:reader_app/widgets/bookDetails/read_button.dart';
import 'package:reader_app/widgets/slideshow/book_cover_header.dart';
import 'package:reader_app/widgets/slideshow/book_info_card.dart';
import 'package:reader_app/widgets/slideshow/read_button.dart';

class BookDetailsScreen extends StatelessWidget {
  final Read book;

  const BookDetailsScreen({Key? key, required this.book}) : super(key: key);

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
                  BookCoverHeader(book: book),
                  const SizedBox(height: 24),
                  BookDescriptionCard(book: book), // ✅ Show description
                  const SizedBox(height: 24),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: ReadButton(),
            ),
          ],
        ),
      ),
    );
  }
}
