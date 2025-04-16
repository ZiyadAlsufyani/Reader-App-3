import 'package:flutter/material.dart';
import 'package:reader_app/widgets/bookDetails/BookCoverHeader.dart';
import 'package:reader_app/widgets/bookDetails/BookInfoCard.dart';
import 'package:reader_app/widgets/bookDetails/BuyButton.dart';
import 'package:reader_app/widgets/bookDetails/CategoryChips.dart';
import 'package:reader_app/widgets/bookDetails/ReadButton.dart';

class BookDetailScreen extends StatelessWidget {
  const BookDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFFDF6EF),
        body: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Column(
                    children: const [
                      BookCoverHeader(),
                      SizedBox(height: 20),
                      BookDescriptionCard(),
                      SizedBox(height: 12),
                      CategoryChips(),
                      Spacer(), // Push the button to the bottom
                      Padding(
                        padding:
                            EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                        child: ReadButton(),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
