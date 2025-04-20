import 'package:flutter/material.dart';

class BookHeader extends StatelessWidget {
  final String title;
  final String author;
  final int pages;

  const BookHeader({
    super.key,
    required this.title,
    required this.author,
    required this.pages,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context),
        ),
        const Spacer(),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text(
              'للمؤلف: $author\n$pages صفحة',
              style: const TextStyle(fontSize: 14),
              textAlign: TextAlign.right,
            ),
          ],
        ),
      ],
    );
  }
}
