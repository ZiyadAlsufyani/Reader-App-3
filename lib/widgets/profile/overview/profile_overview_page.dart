import 'package:flutter/material.dart';
import 'package:reader_app/widgets/profile/overview/profile_info_card.dart';
import 'package:reader_app/widgets/profile/overview/goal_progress_card.dart';

class ProfileOverviewPage extends StatelessWidget {
  const ProfileOverviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const ProfileInfoCard(),
        const SizedBox(height: 16),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4.0),
          child: Text(
            'أهداف القراءة',
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        const SizedBox(height: 12),
        const GoalProgressCard(
          title: 'القراءة اليومية',
          subtitle: 'دقيقة 25/30',
          progress: 25 / 30,
          icon: Icons.access_time,
        ),
        const SizedBox(height: 12),
        const GoalProgressCard(
          title: 'كتب الشهر',
          subtitle: 'كتاب 3/4',
          progress: 3 / 4,
          icon: Icons.check_box_outlined,
        ),
      ],
    );
  }
}
