import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reader_app/providers/book_provider.dart';
import 'package:reader_app/widgets/bookDetails/book_cover_header.dart';
import 'package:reader_app/widgets/bookDetails/book_info_card.dart';
import 'package:reader_app/widgets/bookDetails/category_chips.dart';
import 'package:reader_app/widgets/bookDetails/read_button.dart';

class BookDetailsScreen extends StatelessWidget {
  const BookDetailsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final book = Provider.of<BookProvider>(context).book;

    if (book == null) {
      return const Scaffold(
        body: Center(child: Text('لا يوجد كتاب لعرضه')),
      );
    }

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Column(
          children: [
            Expanded(
              child: ListView(
                children: [
                  BookCoverHeader(book: book),
                  const SizedBox(height: 24),
                  BookDescriptionCard(book: book),
                  const SizedBox(height: 24),
                  CategoryChips(categories: book.categories),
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
