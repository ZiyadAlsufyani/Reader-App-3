import 'package:flutter/material.dart';
import 'package:reader_app/widgets/profile/section_title.dart';

class ProfileStatsPage extends StatelessWidget {
  const ProfileStatsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        SectionTitle(title: 'إحصائيات القراءة'),
        SizedBox(height: 100, child: Center(child: Text("📊 Coming soon!"))),
      ],
    );
  }
}
