import 'package:flutter/material.dart';
import 'package:reader_app/core/constants/constants.dart';

class PopUpMessage {
  static void show(BuildContext context, String label) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        backgroundColor: Constants.BookBackgroundColor,
        contentPadding: const EdgeInsets.all(20),
        content: Text(
          label,
          style: const TextStyle(fontSize: 16),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('حسناً'),
          ),
        ],
      ),
    );
  }
}
