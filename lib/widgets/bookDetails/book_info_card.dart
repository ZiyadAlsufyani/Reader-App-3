// import 'package:flutter/material.dart';
// import 'package:reader_app/data/Book.dart';

// class BookDescriptionCard extends StatelessWidget {
//   final Book book;

//   const BookDescriptionCard({required this.book, Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       child: Container(
//         padding: const EdgeInsets.all(16),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(16),
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Text(
//               'الوصف',
//               style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
//             ),
//             const SizedBox(height: 10),
//             Text(
//               book.description,
//               style: const TextStyle(fontSize: 14, height: 1.6),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
