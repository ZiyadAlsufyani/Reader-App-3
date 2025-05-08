import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reader_app/models/Read.dart';
import 'package:reader_app/providers/book_provider.dart';
import 'package:reader_app/widgets/bookDetails/book_cover_header.dart';
import 'package:reader_app/widgets/bookDetails/book_info_card.dart';
import 'package:reader_app/widgets/bookDetails/category_chips.dart';
import 'package:reader_app/widgets/bookDetails/read_button.dart';
import 'package:reader_app/widgets/slideshow/book_cover_header.dart';
import 'package:reader_app/widgets/slideshow/book_info_card.dart';
import 'package:reader_app/widgets/slideshow/category_chips.dart';
import 'package:reader_app/widgets/slideshow/read_button.dart';

class BookDetailsScreen extends StatelessWidget {
  const BookDetailsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // final book = Provider.of<BookProvider>(context).book;
    final book = ModalRoute.of(context)!.settings.arguments as Read;

    if (book == null) {
      return const Scaffold(
        body: Center(child: Text('لا يوجد كتاب لعرضه')),
      );
    }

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
                  // BookDescriptionCard(book: book.description),
                  // const SizedBox(height: 24),
                  // CategoryChips(categories: book.categories),
                  // const SizedBox(height: 24),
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
