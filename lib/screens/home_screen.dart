// import 'package:flutter/material.dart';
// import 'package:reader_app/Network/cache/cached_read.dart';
// import 'package:reader_app/Network/cache/read_repository.dart';
// import 'package:reader_app/widgets/mainwidget/book_section.dart';
// import 'package:reader_app/widgets/mainwidget/continue_reading_card.dart';
// import 'package:reader_app/widgets/mainwidget/home_header.dart';
// // import 'package:reader_app/services/screen_analytics_mixin.dart'; // No longer needed with FirebaseAnalyticsObserver

// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});

//   @override
//   State<HomeScreen> createState() => _MainScreenState();
// }

// class _MainScreenState extends State<HomeScreen> {
//   late final Future<List<CachedRead>> trendingFuture;
//   late final Future<List<CachedRead>> historyFuture;
//   late final Future<List<CachedRead>> selfDevFuture;

//   final ReadRepository repository = ReadRepository();

//   @override
//   void initState() {
//     super.initState();
//     // Screen tracking now handled automatically by FirebaseAnalyticsObserver
//     trendingFuture = repository.getReads(5);
//     historyFuture = repository.getReads(5);
//     selfDevFuture = repository.getReads(5);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: SingleChildScrollView(
//         child: Stack(
//           children: [
//             // Background image and gradient
//             const HomeHeader(),
//             Container(
//               // push down below image height
//               margin: const EdgeInsets.only(top: 220),
//               decoration: BoxDecoration(
//                 color: Theme.of(context).scaffoldBackgroundColor,
//                 borderRadius: const BorderRadius.only(
//                   topLeft: Radius.circular(24),
//                   topRight: Radius.circular(24),
//                 ),
//                 boxShadow: [
//                   BoxShadow(
//                     color: const Color.fromARGB(255, 0, 0, 0),
//                     blurRadius: 4,
//                     offset: const Offset(0, 4),
//                   ),
//                 ],
//               ),
//               child: Column(
//                 children: [
//                   const SizedBox(height: 20),
//                   BookSection(
//                       category: 'الرائجة الآن 🔥', booksFuture: trendingFuture),
//                   BookSection(
//                       category: 'التاريخ والحضارات 📚',
//                       booksFuture: historyFuture),
//                   BookSection(
//                       category: 'تطوير الذات 🧠', booksFuture: selfDevFuture),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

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
  late final Future<List<CachedRead>> trendingFuture;
  late final Future<List<CachedRead>> historyFuture;
  late final Future<List<CachedRead>> selfDevFuture;

  final ReadRepository repository = ReadRepository();

  @override
  void initState() {
    super.initState();
    // Using memoized futures prevents re-fetching data during scroll
    trendingFuture = repository.getReads(5);
    historyFuture = repository.getReads(5);
    selfDevFuture = repository.getReads(5);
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
                        category: 'الرائجة الآن 🔥', 
                        booksFuture: trendingFuture
                    ),
                    BookSection(
                        category: 'التاريخ والحضارات 📚',
                        booksFuture: historyFuture
                    ),
                    BookSection(
                        category: 'تطوير الذات 🧠', 
                        booksFuture: selfDevFuture
                    ),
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