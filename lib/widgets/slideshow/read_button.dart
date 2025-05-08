import 'package:flutter/material.dart';
import 'package:reader_app/screens/book_content_screen.dart';

class ReadButton extends StatelessWidget {
  const ReadButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        minimumSize: const Size(double.infinity, 50),
      ),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const BookContentScreen(),
          ),
        );
        // TODO: Navigate to reading screen
      },
      child: Text(
        'إقرأ الآن',
        style: Theme.of(context).textTheme.bodyMedium,
      ),
    );
  }
}
