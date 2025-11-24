import 'package:flutter/material.dart';
import 'package:reader_app/widgets/profile/achievements/achievement_card.dart';
import 'package:reader_app/widgets/profile/section_title.dart';

class ProfileAchievementsPage extends StatelessWidget {
  const ProfileAchievementsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final items = <AchievementCard>[
      AchievementCard(
        icon: Icons.bolt_rounded,
        title: 'القارئ السريع',
        subtitle: 'اقرأ 5 كتب في شهر',
        unlocked: true,
        accent: Colors.amber,
      ),
      AchievementCard(
        icon: Icons.menu_book_rounded,
        title: 'الكتاب الأول',
        subtitle: 'اقرأ كتابك الأول',
        unlocked: true,
        accent: Colors.amber,
      ),
      AchievementCard(
        icon: Icons.explore_outlined,
        title: 'مستكشف الأنواع',
        subtitle: 'اقرأ كتب من 10 أنواع مختلفة',
        unlocked: true,
        accent: Colors.amber,
      ),
      AchievementCard(
        icon: Icons.bug_report_outlined,
        title: 'دودة الكتب',
        subtitle: 'اقرأ 50 كتاب',
        unlocked: false,
        accent: Colors.amber,
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle(title: 'إنجازاتك'),
        const SizedBox(height: 12),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: items.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            mainAxisExtent: 230,
          ),
          itemBuilder: (context, i) => items[i],
        ),
      ],
    );
  }
}
