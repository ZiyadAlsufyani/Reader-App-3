import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reader_app/core/constants/constants.dart';
import 'package:reader_app/data/Book.dart';
import 'package:reader_app/providers/book_provider.dart';

class BookDetailsScreen extends StatelessWidget {
  const BookDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bookProvider = Provider.of<BookProvider>(context);
    final Book? book = bookProvider.book;

    if (book == null) {
      return const Scaffold(
        body: Center(child: Text('لا يوجد كتاب لعرضه')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(book.title),
        backgroundColor: Constants.BookBackgroundColor,
        iconTheme: IconThemeData(
          color: Constants.mainTextColor,
        ),
        titleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Constants.mainTextColor,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                book.imagePath,
                height: 250,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              book.title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'الكاتب: ${book.author}',
              style: const TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              book.description,
              style: const TextStyle(
                fontSize: 16,
                height: 1.6,
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: List.generate(5, (index) {
                return Icon(
                  index < book.rating.round() ? Icons.star : Icons.star_border,
                  color: Colors.amber,
                  size: 24,
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
