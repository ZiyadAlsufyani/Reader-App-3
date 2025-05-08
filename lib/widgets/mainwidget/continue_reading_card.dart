import 'package:flutter/material.dart';
import '../../core/constants/constants.dart';

class ContinueReadingCard extends StatelessWidget {
  const ContinueReadingCard({super.key});

  // lastReadBookId;

  // void didChangeDependencies() {
  //   super.didChangeDependencies();

  //   final lastReadBookId = Provider.of<#####>(context).book;
  //   if (user != null) {
  //     title = book.title;
  //     author = book.author;
  //     cover = book.cover;
  //     progress = book.progress;
  //     lastReadBookId = book.lastReadBookId;
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // TODO: go to lastReadBookId details page
        // Navigator.pushNamed(context, '/book-details', arguments: lastReadBookId);
      },
      child: Container(
        height: 120,
        padding: const EdgeInsets.all(12),
        margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: const Color.fromARGB(50, 0, 0, 0),
              blurRadius: 2,
              offset: const Offset(0, 4),
            ),
          ],
          color: Theme.of(context).colorScheme.primary,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Container(
              //TODO: bring lastReadBookId cover image
              width: 60,
              height: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.book, size: 40),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'عنوان الكتاب', //TODO: bring lastReadBookId title
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'اسم الكاتب', //TODO: bring lastReadBookId author's name
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                  ClipRRect(
                    child: LinearProgressIndicator(
                      value: 0.8, //TODO: bring lastReadBookId progress
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            const Icon(
              Icons.play_arrow,
              size: 28,
            ),
          ],
        ),
      ),
    );
  }
}
