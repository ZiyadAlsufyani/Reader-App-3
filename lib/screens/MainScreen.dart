import 'package:flutter/material.dart';
import 'package:reader_app/data/Book.dart';
import 'package:reader_app/widgets/mainwidget/BookSection.dart';
import 'package:reader_app/widgets/mainwidget/ContinueReadingCard.dart';
import 'package:reader_app/widgets/mainwidget/MainHeader.dart';
import '../core/constants/constants.dart';

import '../widgets/common/bottom_app_bar.dart';

class MainMenuPage1 extends StatelessWidget {
  const MainMenuPage1({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Book> trendingBooks = [...books];

    return Scaffold(
      backgroundColor: Constants.backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const MainHeader(),
              const ContinueReadingCard(),
              const SizedBox(height: 20),
              BookSection(title: 'الرائجة الآن 🔥', books: trendingBooks),
              BookSection(title: 'التاريخ والحضارات 📚', books: trendingBooks),
              BookSection(title: 'تطوير الذات 🧠', books: trendingBooks),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const CustomBottomAppBar(selectedIndex: 0),
    );
  }
}
