import 'package:flutter/material.dart';
import 'package:reader_app/screens/BookDetailsScreen%20.dart';
import 'package:reader_app/widgets/homepage/NavigationBar.dart';
import '../core/constants/constants.dart';
import '../widgets/common/bottom_app_bar.dart';

class MainMenuPage extends StatefulWidget {
  const MainMenuPage({super.key});

  @override
  State<MainMenuPage> createState() => _MainMenuPageState();
}

class _MainMenuPageState extends State<MainMenuPage> {
  final ScrollController _scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Constants.backgroundColor,
      body: Stack(
        children: [
          // Positioned.fill(
          //   child: Image.asset(
          //     'assets/illustrations/pinkocean.png',
          //     fit: BoxFit.cover,
          //   ),
          // ),
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color.fromARGB(76, 255, 255, 255),
                    Color.fromARGB(179, 255, 255, 255),
                  ],
                ),
              ),
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              controller: _scrollController,
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.topRight,
                    child: Container(
                      margin:
                          const EdgeInsets.only(top: 24, bottom: 24, right: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            margin: const EdgeInsets.only(right: 16, top: 32),
                            child: Text(
                              'أهلاً بعودتك يا تركي', //TODO: extract the name of the user
                              style: TextStyle(
                                color: Constants.mainTextColor,
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Container(
                            margin: const EdgeInsets.only(right: 16, top: 8),
                            child: Text(
                              '12 يوم قراءة متواصلة، استمر ✊', //TODO: extract the streak of the user
                              style: TextStyle(
                                color: Constants.subtitleTextColor,
                                fontSize: 20,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Column(
                    children: [
                      _bookSection('الرائجة الآن 🔥'),
                      _continueBookWidget(),
                      _bookSection('التاريخ والحضارات 📚'),
                      _bookSection('تطوير الذات 🧠'),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: const CustomBottomAppBar(selectedIndex: 0),
      // bottomNavigationBar: NavigationB(),
    );
  }

  //TODO: after connecting api, make this widget show info about last read book
  Widget _continueBookWidget() {
    return GestureDetector(
      onTap: () {
        // TODO: make the user go to the last read book (saved locally)
      },
      child: Container(
        height: 120,
        padding: const EdgeInsets.all(12),
        margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [
            Color.fromARGB(255, 250, 245, 233),
            Color(0xFFFAF9F6),
          ], begin: Alignment.bottomRight, end: Alignment.centerLeft),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.black45, width: 0.5),
        ),
        child: Row(
          children: [
            Container(
              width: 60,
              height: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.book, size: 40, color: Colors.black54),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        // TODO: extract the name of last read book title
                        'عنوان الكتاب',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Constants.mainTextColor,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'اسم الكاتب',
                        // TODO: extract the name of last read book author
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          color: Constants.subtitleTextColor,
                        ),
                      ),
                    ],
                  ),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: 0.4,
                      backgroundColor: Colors.grey[300],
                      color: Constants.mainTextColor,
                      minHeight: 6,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Container(
              width: 24,
              alignment: Alignment.center,
              child:
                  const Icon(Icons.play_arrow, size: 24, color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }

  Widget _bookSection(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text(
              title,
              style: TextStyle(
                color: Constants.mainTextColor,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            TextButton(
              onPressed: () {
                // Navigator.push(
                //   context,
                //   MaterialPageRoute(builder: (_) => const BookDetailScreen()),
                // );
              },
              child: Text(
                'عرض الكل >',
                style: TextStyle(
                  fontSize: 14,
                  color: Constants.sideButtonColor,
                ),
              ),
            ),
          ]),
          const SizedBox(height: 8),
          SizedBox(
            height: 150,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount:
                  5, //TODO: list of books length instead of a number (ex: books_hot.length())
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const BookDetailScreen()),
                    );
                  },
                  child: Container(
                    width: 100,
                    margin: const EdgeInsets.only(right: 10),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 243, 241, 234),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    // Optional: Add content like book cover, title here
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
