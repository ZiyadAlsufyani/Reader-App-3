import 'package:flutter/material.dart';
import 'package:reader_app/data/BookPageModel.dart';

class BookContentPage extends StatelessWidget {
  final BookPageModel page;

  const BookContentPage({Key? key, required this.page}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (page.generatedTitle != null)
            Text(
              page.generatedTitle!,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          const SizedBox(height: 10),
          Text(
            page.summarizedText ?? page.originalText,
            style: const TextStyle(
              fontSize: 18,
              height: 1.6,
            ),
            textAlign: TextAlign.right,
          ),
          const SizedBox(height: 20),
          if (page.titleImageUrl != null)
            Image.network(
              page.titleImageUrl!,
              height: 250,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
        ],
      ),
    );
  }
}
