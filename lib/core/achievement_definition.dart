import 'package:flutter/material.dart';

class AchievementDefinition {
  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color accent;
  final int requiredCount;

  const AchievementDefinition({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accent,
    this.requiredCount = 1,
  });
}

// Static definitions of all available achievements
final List<AchievementDefinition> achievementDefinitions = [
  const AchievementDefinition(
    id: 'fast_reader',
    title: 'القارئ السريع',
    subtitle: 'اقرأ 5 كتب في شهر',
    icon: Icons.bolt_rounded,
    accent: Colors.amber,
    requiredCount: 5,
  ),
  const AchievementDefinition(
    id: 'first_book',
    title: 'الكتاب الأول',
    subtitle: 'اقرأ كتابك الأول',
    icon: Icons.menu_book_rounded,
    accent: Colors.amber,
    requiredCount: 1,
  ),
  const AchievementDefinition(
    id: 'genre_explorer',
    title: 'مستكشف الأنواع',
    subtitle: 'اقرأ كتب من 10 أنواع مختلفة',
    icon: Icons.explore_outlined,
    accent: Colors.amber,
    requiredCount: 10,
  ),
  const AchievementDefinition(
    id: 'bookworm',
    title: 'دودة الكتب',
    subtitle: 'اقرأ 50 كتاب',
    icon: Icons.bug_report_outlined,
    accent: Colors.amber,
    requiredCount: 50,
  ),
];
