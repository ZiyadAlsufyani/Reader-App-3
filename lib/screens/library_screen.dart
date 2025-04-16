import 'package:flutter/material.dart';
import 'package:reader_app/core/constants/constants.dart';
import 'package:reader_app/screens/BookDetailsScreen%20.dart';
import 'package:reader_app/widgets/bottom_app_bar.dart';

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  final TextEditingController _searchController = TextEditingController();
  bool _isLoading = true;
  List<Map<String, String>> filteredBooks = [];

  final List<Map<String, String>> sampleBooks = [
    {'title': 'الخيميائي', 'author': 'باولو كويلو'},
    {'title': 'نظرية الفستق', 'author': 'فهد عامر الأحمدي'},
    {'title': 'أب غني أب فقير', 'author': 'روبرت كيوساكي'},
    {'title': 'أب غني أب فقير', 'author': 'روبرت كيوساكي'},
    {'title': 'قوة العادات', 'author': 'تشارلز دوهيج'},
    {'title': 'قوة العادات', 'author': 'تشارلز دوهيج'},
    {'title': 'الرجال من المريخ', 'author': 'جون جراي'},
    {'title': 'الرجال من المريخ', 'author': 'جون جراي'},
    {'title': 'الرجال من المريخ', 'author': 'جون جراي'},
    {'title': 'عقل غير هادئ', 'author': 'كاي جاميسون'},
  ];

  @override
  void initState() {
    super.initState();
    _loadBooks();
  }

  Future<void> _loadBooks() async {
    await Future.delayed(const Duration(seconds: 1)); // Simulate loading
    setState(() {
      filteredBooks = sampleBooks;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Header
              Align(
                alignment: Alignment.topRight,
                child: Container(
                  margin: const EdgeInsets.only(top: 24, bottom: 24, right: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: const EdgeInsets.only(right: 16, top: 32),
                        child: Text(
                          'المكتبة',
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
                          'إبحث في محفوظات المكتبة',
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

              // Search Bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: TextField(
                  controller: _searchController,
                  onChanged: (query) async {
                    setState(() {
                      _isLoading = true;
                    });
                    await Future.delayed(const Duration(seconds: 1));
                    setState(() {
                      filteredBooks = sampleBooks
                          .where((book) =>
                              book['title']!.contains(query) ||
                              book['author']!.contains(query))
                          .toList();
                      _isLoading = false;
                    });
                  },
                  decoration: InputDecoration(
                    hintText: 'ابحث عن كتاب...',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              if (_isLoading)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 50),
                  child: CircularProgressIndicator(),
                )
              else if (filteredBooks.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 50),
                  child: Text(
                    'لا توجد نتائج للبحث',
                    style: TextStyle(
                      color: Constants.subtitleTextColor,
                      fontSize: 18,
                    ),
                  ),
                )
              else
                _bookSection('النتائج', filteredBooks),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const CustomBottomAppBar(selectedIndex: 1),
    );
  }

  Widget _bookSection(String title, List<Map<String, String>> books) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: Constants.mainTextColor,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          GridView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: books.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.6,
            ),
            itemBuilder: (context, index) {
              final book = books[index];
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const BookDetailScreen()),
                  );
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 243, 241, 234),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Container(
                          margin: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade300,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(Icons.book,
                              size: 40, color: Colors.black54),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: Text(
                          book['title'] ?? '',
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Constants.mainTextColor,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 4),
                        child: Text(
                          book['author'] ?? '',
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12,
                            color: Constants.subtitleTextColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
