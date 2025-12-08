import 'package:flutter/material.dart';
import 'package:reader_app/Network/cache/cached_read.dart';
import 'package:reader_app/Network/cache/read_repository.dart';
import 'package:reader_app/widgets/mainwidget/book_section.dart';
import 'package:reader_app/widgets/mainwidget/home_header.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<HomeScreen> {
  late final Future<List<CachedRead>> personalGrowth;
  late final Future<List<CachedRead>> education;
  late final Future<List<CachedRead>> history;

  final ReadRepository repository = ReadRepository();

  @override
  void initState() {
    super.initState();
    // Using memoized futures prevents re-fetching data during scroll
    personalGrowth = repository.getReadsByCategory("PERSONAL_GROWTH");
    education = repository.getReadsByCategory("EDUCATION");
    history = repository.getReadsByCategory("HISTORY");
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
                shadowColor: Theme.of(context).shadowColor.withOpacity(0.45),
                color: Theme.of(context).scaffoldBackgroundColor,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    BookSection(
                        category: 'تطوير الذات', booksFuture: personalGrowth),
                    BookSection(category: 'تعليم', booksFuture: education),
                    BookSection(category: 'تاريخ', booksFuture: history),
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
