import 'package:flutter/material.dart';

class BookDescriptionCard extends StatelessWidget {
  const BookDescriptionCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'الوصف',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                // Text(
                //   '\$12',
                //   style: TextStyle(fontSize: 16),
                // ),
              ],
            ),
            SizedBox(height: 10),
            Text(
              'هذا الكتاب رحلة عبر أمريكا الحديثة، تدمج بين الحرفية والقوة الدرامية بأسلوب رائع وجذاب.',
              style: TextStyle(fontSize: 14, height: 1.6),
            ),
          ],
        ),
      ),
    );
  }
}
