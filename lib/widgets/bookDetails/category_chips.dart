// import 'package:flutter/material.dart';

// class CategoryChips extends StatelessWidget {
//   final List<String> categories;

//   const CategoryChips({required this.categories, Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     final colors = [Colors.yellow[100], Colors.pink[100], Colors.blue[100]];

//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       child: Wrap(
//         spacing: 8,
//         children: List.generate(categories.length, (index) {
//           return Chip(
//             label: Text(categories[index]),
//             backgroundColor: colors[index % colors.length],
//           );
//         }),
//       ),
//     );
//   }
// }
