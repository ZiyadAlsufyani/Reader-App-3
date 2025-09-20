import 'package:flutter/material.dart';
import 'package:reader_app/widgets/profile/achievements/achievement_card.dart';
import 'package:reader_app/widgets/profile/section_title.dart';

class AchievementsGrid extends StatelessWidget {
  const AchievementsGrid({super.key});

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
      AchievementCard(
        icon: Icons.wb_sunny_outlined,
        title: 'الطائر المبكر',
        subtitle: 'اقرأ قبل السادسة صباحاً 5 مرات',
        unlocked: false,
        accent: Colors.amber,
      ),
      AchievementCard(
        icon: Icons.nightlight_round,
        title: 'بومة الليل',
        subtitle: 'اقرأ بعد منتصف الليل 10 مرات',
        unlocked: true,
        accent: Colors.amber,
      ),
      AchievementCard(
        icon: Icons.share_outlined,
        title: 'القارئ الاجتماعي',
        subtitle: 'شارك 10 توصيات كتب',
        unlocked: true,
        accent: Colors.amber,
      ),
      AchievementCard(
        icon: Icons.star_border_rounded,
        title: 'الناقد',
        subtitle: 'اكتب 25 مراجعة كتاب',
        unlocked: false,
        accent: Colors.amber,
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle(title: 'جميع الإنجازات'),
        const SizedBox(height: 12),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: items.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            mainAxisExtent: 190,
          ),
          itemBuilder: (context, i) => items[i],
        ),
      ],
    );
  }
}
