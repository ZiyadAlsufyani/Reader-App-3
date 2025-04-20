import 'package:flutter/material.dart';

class ReadingProgressIndicator extends StatelessWidget {
  const ReadingProgressIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    final int booksFinished = 6;
    final int totalBooks = 10;
    final double progress = booksFinished / totalBooks;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$booksFinished of $totalBooks books finished',
          style: const TextStyle(fontSize: 16),
        ),
        const SizedBox(height: 10),
        LinearProgressIndicator(
          value: progress,
          minHeight: 10,
          borderRadius: BorderRadius.circular(6),
        ),
      ],
    );
  }
}
