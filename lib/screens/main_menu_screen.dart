import 'package:flutter/material.dart';
import 'package:reader_app/screens/BookDetailsScreen%20.dart';
import 'package:reader_app/widgets/homepage/NavigationBar.dart';
import '../core/constants/constants.dart';
import '../widgets/bottom_app_bar.dart';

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
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.white.withOpacity(0.3),
                    Colors.white.withOpacity(0.7),
                  ],
                ),
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: Container(
                    margin:
                        const EdgeInsets.only(top: 24, bottom: 24, right: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment
                          .start, // aligns texts to right in RTL
                      children: [
                        Container(
                          margin: const EdgeInsets.only(
                              right: 16, top: 32), // margin from top and right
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
                          margin: const EdgeInsets.only(
                              right: 16, top: 8), // slight margin between texts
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
                Container(
                  padding: const EdgeInsets.only(top: 16, bottom: 16),
                  margin: const EdgeInsets.only(left: 42, right: 42),
                  decoration: BoxDecoration(
                      color: const Color.fromARGB(20, 255, 255, 255),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: Colors.black45, width: 1.5)),
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _iconButton(Icons.star_outline, 'إنجازات'),
                        _iconButton(Icons.play_arrow_outlined, 'استكمل'),
                        _iconButton(Icons.shuffle_outlined, 'كتاب عشوائي'),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Expanded(
                  child: ListView(
                    controller: _scrollController,
                    children: [
                      _bookSection('الرائجة الآن 🔥'),
                      _bookSection('التاريخ والحضارات 📚'),
                      _bookSection('تطوير الذات 🧠'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: const CustomBottomAppBar(selectedIndex: 0),
      // bottomNavigationBar: NavigationB(),
    );
  }

  Widget _iconButton(IconData icon, String label) {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
              color: const Color.fromARGB(50, 255, 255, 255),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.black54, width: 1)),
          child: IconButton(
            icon: Icon(icon, size: 40, color: Colors.black87),
            onPressed: () {},
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFF808080),
            fontSize: 14,
          ),
        )
      ],
    );
  }

  Widget _bookSection(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16),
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
