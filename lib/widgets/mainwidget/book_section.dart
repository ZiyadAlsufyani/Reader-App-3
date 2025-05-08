import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reader_app/core/constants/constants.dart';
// import 'package:reader_app/data/Book.dart';
import 'package:reader_app/models/Read.dart';
import 'package:reader_app/providers/book_provider.dart';
import 'package:reader_app/widgets/API/api_service.dart';
import 'package:reader_app/widgets/common/books.dart';

class BookSection extends StatelessWidget {
  final String title;
  final Future<List<Read?>> books;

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
              style: Theme.of(context).textTheme.titleMedium,
            ),
            TextButton(
              onPressed: () {
                // TODO: Navigate to full list of books for current tab (ex: books_hot)
                // Navigator.push(
              },
              child: Text(
                'عرض الكل >',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          ]),
          const SizedBox(height: 8),
          SizedBox(
            height: 260,
            child: FutureBuilder<List<Read?>>(
              future: books,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text('خطأ: ${snapshot.error}'));
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text('لا توجد نتائج للبحث'));
                }

                final bookList = snapshot.data!;
                return ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: bookList.length,
                  itemBuilder: (context, index) {
                    final book = bookList[index];

                    return Padding(
                      padding: const EdgeInsets.only(
                          left: 8, right: 8), // spacing between cards
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            '/book-details',
                            arguments: book,
                          );
                        },
                        child: BookCard(
                          imagePath: book?.thumbnailUrl ?? '',
                          category: '',
                          title: book?.title ?? '',
                          author: book?.AuthorName ?? '',
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
