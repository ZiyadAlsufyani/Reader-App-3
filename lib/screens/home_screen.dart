import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reader_app/Network/cache/cached_read.dart';
import 'package:reader_app/Network/cache/read_repository.dart';
import 'package:reader_app/models/BookCategory.dart';
import 'package:reader_app/models/User.dart';
import 'package:reader_app/providers/user_provider.dart';
import 'package:reader_app/widgets/mainwidget/book_section.dart';
import 'package:reader_app/widgets/mainwidget/home_header.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<HomeScreen> {
  final ReadRepository repository = ReadRepository();

  // Cache futures to prevent reloading on every build
  // Key: Category definition (enum), Value: Future of books
  final Map<BookCategory, Future<List<CachedRead>>> _categoryFutures = {};

  // Translation map for categories
  final Map<BookCategory, String> _categoryTranslations = {
    BookCategory.FICTION: 'خيال',
    BookCategory.PERSONAL_GROWTH: 'تطوير الذات',
    BookCategory.EDUCATION: 'تعليم',
    BookCategory.HISTORY: 'تاريخ',
    BookCategory.TECHNOLOGY: 'تكنولوجيا',
    BookCategory.SCIENCE: 'علوم',
    BookCategory.ART: 'فن',
    BookCategory.BUSINESS: 'أعمال',
    BookCategory.BIOGRAPHY: 'سيرة ذاتية',
    BookCategory.OTHER: 'أخرى',
  };

  @override
  void initState() {
    super.initState();
    // Initial fetch handled in `didChangeDependencies` or via `UserProvider` updates
  }

  Future<List<CachedRead>> _getBufferedFuture(BookCategory category) {
    if (_categoryFutures.containsKey(category)) {
      return _categoryFutures[category]!;
    }
    final future = repository.getReadsByCategory(
        category.toString().split('.').last); // Enum to string key
    _categoryFutures[category] = future;
    return future;
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<UserProvider>(
      builder: (context, userProvider, child) {
        final User? user = userProvider.user;

        // Simplify list of followed categories
        final List<BookCategory> followedCategories =
            user?.followedCategories?.toList() ?? [];

        return SafeArea(
          child: SingleChildScrollView(
            // Optimization: bouncing physics feels smoother than clamping
            physics: const BouncingScrollPhysics(),
            child: Stack(
              children: [
                // Background image
                const HomeHeader(),

                // 🚀 OPTIMIZATION: Use Material for the white background
                Padding(
                  padding: const EdgeInsets.only(top: 220),
                  child: Material(
                    elevation: 8, // Native shadow (Fast)
                    shadowColor:
                        Theme.of(context).shadowColor.withOpacity(0.45),
                    color: Theme.of(context).scaffoldBackgroundColor,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(24),
                      topRight: Radius.circular(24),
                    ),
                    child: Container(
                        // Ensure minimum height to fill screen if content is small
                        constraints: BoxConstraints(
                          minHeight: MediaQuery.of(context).size.height -
                              220 -
                              kSafeAreaHeight,
                        ),
                        child: Column(
                          children: [
                            const SizedBox(height: 20),

                            // Dynamic Content
                            if (userProvider.isLoading)
                              const Padding(
                                padding: EdgeInsets.all(50.0),
                                child:
                                    Center(child: CircularProgressIndicator()),
                              )
                            else if (followedCategories.isEmpty)
                              // Empty state
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 40, vertical: 100),
                                child: Center(
                                  child: Text(
                                    "لا تتابع أي فئات حالياً اذهب لصفحة الاستكشاف لاكتشاف المزيد",
                                    textAlign: TextAlign.center,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyLarge
                                        ?.copyWith(
                                          color: Colors.grey[600],
                                          height: 1.5,
                                        ),
                                  ),
                                ),
                              )
                            else
                              // List of followed categories
                              ...followedCategories.map((category) {
                                return BookSection(
                                  category: _categoryTranslations[category] ??
                                      category.toString().split('.').last,
                                  categoryKey:
                                      category.toString().split('.').last,
                                  booksFuture: _getBufferedFuture(category),
                                );
                              }),

                            // Add bottom padding so the last item isn't cut off
                            const SizedBox(height: 50),
                          ],
                        )),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // Helper to account for safe area in minHeight calculation
  double get kSafeAreaHeight =>
      MediaQuery.of(context).padding.top +
      MediaQuery.of(context).padding.bottom;
}
