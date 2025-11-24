import 'package:flutter/material.dart';
import 'package:reader_app/Network/API/api_service.dart';
import 'package:reader_app/Network/cache/cached_read.dart';
import 'package:reader_app/Network/cache/read_repository.dart';
import 'package:reader_app/models/Read.dart';
import 'package:reader_app/widgets/mainwidget/book_section.dart';
import 'package:reader_app/widgets/mainwidget/home_header.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<HomeScreen> {
  late Future<List<CachedRead>> education;
  late Future<List<CachedRead>> personalGrowth;
  late Future<List<CachedRead>> history;

  final ReadRepository repository = ReadRepository();

  @override
  void initState() {
    super.initState();
    // Using memoized futures prevents re-fetching data during scroll
    education = repository.getReadsByCategory("EDUCATION");
    personalGrowth = repository.getReadsByCategory("PERSONAL_GROWTH");
    history = repository.getReadsByCategory("HISTORY");
    loaddebug();
  }

  loaddebug() async {
    final reads = await ApiService.listReads();
    for (var read in reads) {
      debugPrint('Read: ${read?.title}, Category: ${read?.category}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        // Optimization: bouncing physics feels smoother than clamping
        physics: const BouncingScrollPhysics(),
        child: Stack(
          children: [
            // Background image
            const HomeHeader(),

            // 🚀 OPTIMIZATION: Use Material for the white background
            // This renders the shadow on the GPU, removing scroll lag.
            Padding(
              padding: const EdgeInsets.only(top: 220),
              child: Material(
                elevation: 8, // Native shadow (Fast)
                shadowColor: Colors.black45,
                color: Theme.of(context).scaffoldBackgroundColor,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    BookSection(
                        category: 'الرائجة الآن 🔥', booksFuture: education),
                    BookSection(
                        category: 'التاريخ والحضارات 📚',
                        booksFuture: personalGrowth),
                    BookSection(
                        category: 'تطوير الذات 🧠', booksFuture: history),
                    // Add bottom padding so the last item isn't cut off
                    const SizedBox(height: 50),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
