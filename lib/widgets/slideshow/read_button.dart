import 'package:flutter/material.dart';
import 'package:reader_app/screens/book_content_screen.dart';

class ReadButton extends StatelessWidget {
  const ReadButton({super.key, required this.readId, required this.readTitle});

  final String readId;
  final String readTitle;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        minimumSize: const Size(double.infinity, 50),
      ),
      onPressed: () {
        // Set the read object in the ReadProvider to use its slides there
        // Navigate to the BookContentScreen
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => BookContentScreen(
              readId: readId,
              readTitle: readTitle,
            ),
          ),
        );
      },
      child: Text(
        'إقرأ الآن',
      ),
    );
  }
}
