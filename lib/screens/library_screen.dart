import 'package:flutter/material.dart';
import 'package:reader_app/widgets/common/bottom_app_bar.dart';
import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:file_picker/file_picker.dart';
import 'package:lottie/lottie.dart'; // Add this import

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  final TextEditingController _searchController = TextEditingController();
  bool _isLoading = true;
  List<Map<String, String>> filteredBooks = [];

  @override
  void initState() {
    super.initState();
    _loadBooks();
  }

  // Simulate loading
  Future<void> _loadBooks() async {
    await Future.delayed(const Duration(seconds: 1));
    setState(() {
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
              Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary,
                    borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(28),
                        bottomRight: Radius.circular(28)),
                    boxShadow: [
                      BoxShadow(
                        color: const Color.fromARGB(50, 0, 0, 0),
                        blurRadius: 2,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.only(bottom: 24, right: 16),
                  child: Column(
                    children: [
                      Align(
                        alignment: Alignment.topRight,
                        child: Container(
                          margin: const EdgeInsets.only(
                              top: 24, bottom: 24, right: 16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                margin:
                                    const EdgeInsets.only(right: 16, top: 32),
                                child: Text(
                                  'المكتبة',
                                  style:
                                      Theme.of(context).textTheme.headlineLarge,
                                ),
                              ),
                              Container(
                                margin:
                                    const EdgeInsets.only(right: 16, top: 8),
                                child: Text(
                                  'إبحث في محفوظات مكتبتك',
                                  style:
                                      Theme.of(context).textTheme.titleMedium,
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
                          // onChanged: (value) => ,
                          decoration: InputDecoration(
                            hintText: 'ابحث عن كتاب...',
                            prefixIcon: const Icon(Icons.search),
                            fillColor: Colors.white,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                        ),
                      ),
                    ],
                  )),
              // Header

              const SizedBox(height: 16),

              // Add Lottie animation for testing
              Container(
                height: 300,
                width: double.infinity,
                margin: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade300)),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 200,
                      width: 200,
                      child: Lottie.network(
                        'https://assets5.lottiefiles.com/packages/lf20_touohxv0.json',
                        fit: BoxFit.contain,
                        repeat: true,
                        errorBuilder: (ctx, e, trace) {
                          safePrint('Lottie error: $e');
                          return Text('Failed to load animation: $e');
                        },
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Lottie Animation Test',
                      style: Theme.of(context).textTheme.titleMedium,
                    )
                  ],
                ),
              ),

              if (_isLoading)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 50),
                  child: CircularProgressIndicator(),
                )
              else if (filteredBooks.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 50),
                  child: Text(
                    'لا توجد نتائج',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                )
            ],
          ),
        ),
      ),
      bottomNavigationBar: const CustomBottomAppBar(selectedIndex: 1),
    );
  }
}
