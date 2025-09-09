import 'package:flutter/material.dart';
import 'package:reader_app/Network/cache/cached_read.dart';
import 'package:reader_app/Network/cache/read_repository.dart';
import 'package:reader_app/widgets/mainwidget/book_section.dart';
import 'package:reader_app/widgets/mainwidget/continue_reading_card.dart';
import 'package:reader_app/widgets/mainwidget/main_header.dart';
import '../widgets/common/bottom_app_bar.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  late final Future<List<CachedRead>> trendingFuture;
  late final Future<List<CachedRead>> historyFuture;
  late final Future<List<CachedRead>> selfDevFuture;

  final ReadRepository repository = ReadRepository();

  @override
  void initState() {
    super.initState();
    trendingFuture = repository.getReads(5);
    historyFuture = repository.getReads(5);
    selfDevFuture = repository.getReads(5);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const MainHeader(),
              const SizedBox(height: 20),
              BookSection(
                  category: 'الرائجة الآن 🔥', booksFuture: trendingFuture),
              ContinueReadingCard(),
              BookSection(
                  category: 'التاريخ والحضارات 📚', booksFuture: historyFuture),
              BookSection(
                  category: 'تطوير الذات 🧠', booksFuture: selfDevFuture),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const CustomBottomAppBar(selectedIndex: 0),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:reader_app/Network/cache/read_repository.dart';
// import 'package:reader_app/models/ModelProvider.dart';
// import 'package:reader_app/models/Read.dart';
// import 'package:reader_app/Network/API/api_service.dart';
// import 'package:reader_app/widgets/mainwidget/book_section.dart';
// import 'package:reader_app/widgets/mainwidget/continue_reading_card.dart';
// import 'package:reader_app/widgets/mainwidget/main_header.dart';

// import '../widgets/common/bottom_app_bar.dart';

// class MainScreen extends StatelessWidget {
//   const MainScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final Future<List<Read?>> trendingBooks = ApiService.listReads(limit: 8);

//     return Scaffold(
//       body: SafeArea(
//         child: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const MainHeader(),
//               const SizedBox(height: 20),
//               BookSection(title: 'الرائجة الآن 🔥', books: trendingBooks),
//               ContinueReadingCard(),
//               BookSection(title: 'التاريخ والحضارات 📚', books: trendingBooks),
//               BookSection(title: 'تطوير الذات 🧠', books: trendingBooks),
//             ],
//           ),
//         ),
//       ),
//       bottomNavigationBar: const CustomBottomAppBar(selectedIndex: 0),
//     );
//   }
// }
