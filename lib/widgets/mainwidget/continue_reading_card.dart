///
///
/// Deprecated: This widget has been replaced by
/// `LibraryContinueReadingCard`
/// in the /library/continue_reading_card.dart.
///
///

// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:reader_app/models/Read.dart';
// import 'package:reader_app/models/UserBookProgress.dart';
// import 'package:reader_app/providers/user_provider.dart';
// import 'package:reader_app/Network/API/api_service.dart';

// class ContinueReadingCard extends StatefulWidget {
//   const ContinueReadingCard({super.key});

//   @override
//   State<ContinueReadingCard> createState() => _ContinueReadingCardState();
// }

// class _ContinueReadingCardState extends State<ContinueReadingCard> {
//   Read? read;
//   UserBookProgress? progress;
//   bool isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     loadContinueReadingData();
//   }

//   Future<void> loadContinueReadingData() async {
//     final user = Provider.of<UserProvider>(context, listen: false).user;
//     if (user == null) return;

//     final fetchedProgress = await ApiService.getLastReadProgress(user.id);
//     if (fetchedProgress == null) {
//       setState(() => isLoading = false);
//       return;
//     }

//     final fetchedRead = await ApiService.getReadById(fetchedProgress.bookId);

//     setState(() {
//       progress = fetchedProgress;
//       read = fetchedRead;
//       isLoading = false;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (isLoading) return const SizedBox(); // or loading widget
//     if (read == null) return const SizedBox();

//     return GestureDetector(
//       onTap: () {
//         // You can pass `read` or just the ID
//         Navigator.pushNamed(context, '/book-details', arguments: read);
//       },
//       child: Container(
//         height: 120,
//         padding: const EdgeInsets.all(12),
//         margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//         decoration: BoxDecoration(
//           color: Theme.of(context).colorScheme.primary,
//           borderRadius: BorderRadius.circular(16),
//           boxShadow: const [
//             BoxShadow(
//                 color: Color.fromARGB(50, 0, 0, 0),
//                 blurRadius: 2,
//                 offset: Offset(0, 4)),
//           ],
//         ),
//         child: Row(
//           children: [
//             Container(
//               width: 60,
//               decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
//               child: const Icon(Icons.book, size: 40),
//             ),
//             const SizedBox(width: 12),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         read!.title,
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                         style: Theme.of(context).textTheme.bodyMedium,
//                       ),
//                       const SizedBox(height: 4),
//                       Text(
//                         read!.authorName,
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                         style: Theme.of(context).textTheme.bodySmall,
//                       ),
//                     ],
//                   ),
//                   ClipRRect(
//                     child: LinearProgressIndicator(
//                       value: (progress!.lastSlideNumber) /
//                           (read!.slides?.length ?? 1),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(width: 12),
//             const Icon(Icons.play_arrow, size: 28),
//           ],
//         ),
//       ),
//     );
//   }
// }
