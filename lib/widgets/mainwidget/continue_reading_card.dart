import 'package:flutter/material.dart';
import '../../core/constants/constants.dart';

class ContinueReadingCard extends StatelessWidget {
  const ContinueReadingCard({super.key});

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
          gradient: const LinearGradient(
            colors: [
              Color.fromARGB(255, 233, 231, 223),
              Color.fromARGB(255, 238, 236, 228)
            ],
            begin: Alignment.bottomRight,
            end: Alignment.centerLeft,
          ),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Container(
              //TODO: bring lastReadBookId cover image
              width: 60,
              height: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.book, size: 40, color: Colors.black54),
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
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Constants.mainTextColor,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'اسم الكاتب', //TODO: bring lastReadBookId author's name
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          color: Constants.subtitleTextColor,
                        ),
                      ),
                    ],
                  ),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: 0.8, //TODO: bring lastReadBookId progress
                      backgroundColor: Constants.backgroundColor,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        Constants.mainTextColor,
                      ),
                      color: Constants.mainTextColor,
                      minHeight: 6,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            const Icon(Icons.play_arrow, size: 24, color: Colors.black54),
          ],
        ),
      ),
    );
  }
}
