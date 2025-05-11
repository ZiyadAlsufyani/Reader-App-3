import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reader_app/models/ModelProvider.dart';
import 'package:reader_app/models/Read.dart';
import 'package:reader_app/providers/user_provider.dart';
import 'package:reader_app/widgets/API/api_service.dart';
// import 'package:reader_app/data/Book.dart';
import 'package:reader_app/widgets/mainwidget/book_section.dart';
import 'package:reader_app/widgets/mainwidget/continue_reading_card.dart';
import 'package:reader_app/widgets/mainwidget/main_header.dart';

import '../widgets/common/bottom_app_bar.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Future<List<Read?>> trendingBooks = ApiService.listReads(limit: 5);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const MainHeader(),
              const SizedBox(height: 20),
              BookSection(title: 'الرائجة الآن 🔥', books: trendingBooks),
              ContinueReadingCard(),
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
