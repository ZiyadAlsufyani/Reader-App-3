import 'package:flutter/material.dart';

class CategoryChips extends StatelessWidget {
  const CategoryChips({super.key});

  @override
  Widget build(BuildContext context) {
    final tags = ['خيال أدبي', 'رواية', 'إثارة'];
    final colors = [Colors.yellow[100], Colors.pink[100], Colors.blue[100]];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Wrap(
        spacing: 8,
        children: List.generate(tags.length, (index) {
          return Chip(
            label: Text(tags[index]),
            backgroundColor: colors[index],
          );
        }),
      ),
    );
  }
}
