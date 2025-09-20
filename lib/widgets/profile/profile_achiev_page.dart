import 'package:flutter/material.dart';
import 'package:reader_app/widgets/profile/section_title.dart';

class ProfileAchievementsPage extends StatelessWidget {
  const ProfileAchievementsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        SectionTitle(title: 'الإنجازات'),
        SizedBox(height: 100, child: Center(child: Text("🏆 Coming soon!"))),
      ],
    );
  }
}
