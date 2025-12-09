// import 'package:flutter/material.dart';

// class BookDescriptionCard extends StatelessWidget {
//   final String? description;

//   const BookDescriptionCard({required this.description, super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       child: Container(
//         padding: const EdgeInsets.all(16),
//         decoration: BoxDecoration(
//           color: Theme.of(context).colorScheme.primary,
//           borderRadius: BorderRadius.circular(16),
//           boxShadow: [
//             BoxShadow(
//               color: Theme.of(context).shadowColor.withOpacity(0.2),
//               blurRadius: 2,
//               offset: Offset(0, 4),
//             ),
//           ],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               'الوصف',
//               style: Theme.of(context).textTheme.titleMedium,
//             ),
//             const SizedBox(height: 10),
//             Text(
//               description ?? 'لا يوجد وصف متاح لهذا الكتاب.',
//               style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//                     height: 1.6,
//                   ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
