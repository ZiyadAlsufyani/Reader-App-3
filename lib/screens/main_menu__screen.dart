import 'package:flutter/material.dart';
import '../core/constants/constants.dart';

class MainMenuPage extends StatefulWidget {
  const MainMenuPage({super.key});

  @override
  State<MainMenuPage> createState() => _MainMenuPageState();
}

class _MainMenuPageState extends State<MainMenuPage> {
  bool _showSearchBar = false;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      if (_scrollController.offset > 50 && !_showSearchBar) {
        setState(() => _showSearchBar = true);
      } else if (_scrollController.offset <= 50 && _showSearchBar) {
        setState(() => _showSearchBar = false);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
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
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  height: _showSearchBar ? 50 : 0,
                  child: _showSearchBar
                      ? Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: TextField(
                            decoration: InputDecoration(
                              hintText: 'البحث',
                              prefixIcon: const Icon(Icons.search),
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                          ),
                        )
                      : const SizedBox.shrink(),
                ),
                Column(children: [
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
                                right: 16,
                                top: 32), // margin from top and right
                            child: const Text(
                              'أهلاً بعودتك يا تركي', //TODO: extract the name of the user
                              style: TextStyle(
                                color: Color(0xFF323232),
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Container(
                            margin: const EdgeInsets.only(
                                right: 16,
                                top: 8), // slight margin between texts
                            child: const Text(
                              '12 يوم قراءة متواصلة، استمر ✊', //TODO: extract the streak of the user
                              style: TextStyle(
                                color: Color(0xFF323232),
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
                ]),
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
              style: const TextStyle(
                color: Color(0xFF323232),
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            TextButton(
              onPressed: () {
                // Navigator.push(
                // context,
                // MaterialPageRoute(builder: (_) => const 'TODO: name of page to show the full books'()),
                // );
              },
              child: const Text(
                'عرض الكل >',
                style: TextStyle(
                  fontSize: 14,
                  color: Color(0xFF808080),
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
                return Container(
                  width: 100,
                  margin: const EdgeInsets.only(right: 10),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(99, 224, 212, 212),
                    borderRadius: BorderRadius.circular(5),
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
