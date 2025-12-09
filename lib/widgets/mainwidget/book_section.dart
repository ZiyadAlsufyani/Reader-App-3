import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reader_app/Network/cache/cached_read.dart';
import 'package:reader_app/models/ModelProvider.dart'; // For BookCategory
import 'package:reader_app/models/Read.dart';
import 'package:reader_app/providers/user_provider.dart';
import 'package:reader_app/widgets/common/book_card.dart';
import 'package:amplify_flutter/amplify_flutter.dart';

class BookSection extends StatelessWidget {
  final String category; // Display name
  final String categoryKey; // Enum key (e.g. "PERSONAL_GROWTH")
  final Future<List<CachedRead>> booksFuture;

  const BookSection({
    super.key,
    required this.category,
    required this.categoryKey,
    required this.booksFuture,
  });

  @override
  Widget build(BuildContext context) {
    // 1. Resolve the enum from the string key safely
    BookCategory bookCategory;
    try {
      bookCategory = BookCategory.values.firstWhere(
        (e) => e.name == categoryKey,
        orElse: () => BookCategory.OTHER,
      );
    } catch (e) {
      bookCategory = BookCategory.OTHER;
    }

    // 2. Watch UserProvider
    final userProvider = Provider.of<UserProvider>(context);
    final isFollowing =
        userProvider.user?.followedCategories?.contains(bookCategory) ?? false;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(category, style: Theme.of(context).textTheme.titleMedium),
                TextButton(
                  onPressed: () {
                    if (isFollowing) {
                      userProvider.unfollowCategory(bookCategory);
                    } else {
                      userProvider.followCategory(bookCategory);
                    }
                  },
                  child: Text(
                    isFollowing ? 'إلغاء المتابعة' : 'متابعة',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: !isFollowing
                              ? Theme.of(context).primaryColor
                              : null,
                        ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          SizedBox(
            height: 270,
            child: FutureBuilder<List<CachedRead>>(
              future: booksFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text('خطأ: ${snapshot.error}'));
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text('لا توجد نتائج للبحث'));
                }

                final bookList = snapshot.data!;
                return ListView.builder(
                  scrollDirection: Axis.horizontal,
                  // Number of Reads to display (limit to 5 for preview)
                  itemCount: bookList.length > 5 ? 5 : bookList.length,
                  itemBuilder: (context, index) {
                    final cachedRead = bookList[index];
                    // Convert CachedRead to Read before passing to BookCard
                    // this might be inefficient,
                    // TODO: consider refactoring BookCard to accept CachedRead directly
                    final read = Read(
                      id: cachedRead.id,
                      title: cachedRead.title,
                      description: cachedRead.description,
                      authorName: cachedRead.authorName,
                      thumbnailUrl: cachedRead.thumbnailUrl,
                      // Add other fields as needed
                    );
                    // Widget of the read showing its title, image, and author
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: BookCard(read: read),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
