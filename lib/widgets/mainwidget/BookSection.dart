import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reader_app/core/constants/constants.dart';
import 'package:reader_app/data/Book.dart';
import 'package:reader_app/providers/book_provider.dart';
import 'package:reader_app/screens/book_details_screen.dart';
import 'package:reader_app/widgets/common/books.dart';

class BookSection extends StatelessWidget {
  final String title;
  final List<Book> books;

  const BookSection({super.key, required this.title, required this.books});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text(
              title,
              style: TextStyle(
                color: Constants.mainTextColor,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            TextButton(
              onPressed: () {
                // TODO: Navigate to full list of books for current tab (ex: books_hot)
                // Navigator.push(
              },
              child: Text(
                'عرض الكل >',
                style: TextStyle(
                  fontSize: 14,
                  color: Constants.sideButtonColor,
                ),
              ),
            ),
          ]),
          const SizedBox(height: 8),
          SizedBox(
            height: 260,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: books.length,
              itemBuilder: (context, index) {
                final book = books[index];

                return Padding(
                  padding: const EdgeInsets.only(
                      left: 8, right: 8), // 👈 spacing between cards
                  child: GestureDetector(
                    onTap: () {
                      Provider.of<BookProvider>(context, listen: false)
                          .setBook(book);
                      Navigator.pushNamed(context, '/book-details');
                    },
                    child: BookCard(
                      imagePath: book.imagePath,
                      category: book.categories.first,
                      title: book.title,
                      author: book.author,
                      price: 25.0,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
