import 'package:flutter/material.dart';

class ReadButton extends StatelessWidget {
  const ReadButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF004225),
        minimumSize: const Size(double.infinity, 50),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      onPressed: () {
        // TODO: Navigate to reading screen
      },
      child: const Text(
        'إقرأ الآن',
        style: TextStyle(fontSize: 18, color: Colors.white),
      ),
    );
  }
}
