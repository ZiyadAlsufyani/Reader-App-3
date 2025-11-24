import 'package:flutter/material.dart';
import 'package:reader_app/Network/cache/cached_read.dart';
import 'package:reader_app/models/Read.dart';
import 'package:reader_app/widgets/common/book_card.dart';

// class BookSection extends StatelessWidget {
//   final String category;
//   final Future<List<Read?>> booksFuture;

//   const BookSection(
//       {super.key, required this.category, required this.booksFuture});

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8.0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Section header
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 20.0),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(category, style: Theme.of(context).textTheme.titleMedium),
//                 TextButton(
//                   onPressed: () {
//                     //TODO: Navigate to full list of books for current tab (ex: books_hot)
//                     // Navigator.push();
//                   },
//                   child: Text('عرض الكل >',
//                       style: Theme.of(context).textTheme.bodySmall),
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(height: 18),
//           SizedBox(
//             height: 250,
//             child: FutureBuilder<List<Read?>>(
//               future: booksFuture,
//               builder: (context, snapshot) {
//                 if (snapshot.connectionState == ConnectionState.waiting) {
//                   return const Center(child: CircularProgressIndicator());
//                 } else if (snapshot.hasError) {
//                   return Center(child: Text('خطأ: ${snapshot.error}'));
//                 } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
//                   return const Center(child: Text('لا توجد نتائج للبحث'));
//                 }

//                 final bookList = snapshot.data!;
//                 return ListView.builder(
//                   scrollDirection: Axis.horizontal,
//                   // Number of Reads to display (limit to 5 for preview)
//                   itemCount: 5,
//                   itemBuilder: (context, index) {
//                     final cachedRead = bookList[index];
//                     // Convert CachedRead to Read before passing to BookCard
//                     // this might be inefficient,
//                     // TODO: consider refactoring BookCard to accept CachedRead directly
//                     final read = Read(
//                       id: cachedRead?.id,
//                       title: cachedRead!.title,
//                       description: cachedRead.description,
//                       authorName: cachedRead.authorName,
//                       thumbnailUrl: cachedRead.thumbnailUrl,
//                       // Add other fields as needed
//                     );
//                     // Widget of the read showing its title, image, and author
//                     return Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 8),
//                       child: BookCard(read: read),
//                     );
//                   },
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

class BookSection extends StatelessWidget {
  final String category;
  final Future<List<CachedRead>> booksFuture;

  const BookSection(
      {super.key, required this.category, required this.booksFuture});

  @override
  Widget build(BuildContext context) {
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
                    //TODO: Navigate to full list of books for current tab (ex: books_hot)
                    // Navigator.push();
                  },
                  child: Text('عرض الكل >',
                      style: Theme.of(context).textTheme.bodySmall),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          SizedBox(
            height: 250,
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
                  itemCount: 5,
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
