import 'package:flutter/material.dart';

class AchievementIds {
  static const String fastReader = 'fast_reader';
  static const String firstBook = 'first_book';
  static const String genreExplorer = 'genre_explorer';
  static const String bookworm = 'bookworm';
  static const String streakMaster = 'streak_master';
  static const String pageTurner = 'page_turner';
  static const String timeKeeper = 'time_keeper';
  static const String collector = 'collector';
}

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
    id: AchievementIds.fastReader,
    title: 'القارئ السريع',
    subtitle: 'اقرأ 5 كتب في شهر',
    icon: Icons.bolt_rounded,
    accent: Colors.amber,
    requiredCount: 5,
  ),
  const AchievementDefinition(
    id: AchievementIds.firstBook,
    title: 'الكتاب الأول',
    subtitle: 'اقرأ كتابك الأول',
    icon: Icons.menu_book_rounded,
    accent: Colors.amber,
    requiredCount: 1,
  ),
  const AchievementDefinition(
    id: AchievementIds.genreExplorer,
    title: 'مستكشف الأنواع',
    subtitle: 'اقرأ كتب من 10 أنواع مختلفة',
    icon: Icons.explore_outlined,
    accent: Colors.amber,
    requiredCount: 10,
  ),
  const AchievementDefinition(
    id: AchievementIds.bookworm,
    title: 'دودة الكتب',
    subtitle: 'اقرأ 50 كتاب',
    icon: Icons.bug_report_outlined,
    accent: Colors.amber,
    requiredCount: 50,
  ),
  const AchievementDefinition(
    id: AchievementIds.streakMaster,
    title: 'التزام حديدي',
    subtitle: 'حافظ على حماس القراءة لمدة 7 أيام متتالية',
    icon: Icons.local_fire_department_rounded,
    accent: Colors.redAccent,
    requiredCount: 7,
  ),
  const AchievementDefinition(
    id: AchievementIds.pageTurner,
    title: 'مقّلب الصفحات',
    subtitle: 'اقرأ 100 صفحة',
    icon: Icons.layers_rounded,
    accent: Colors.teal,
    requiredCount: 100,
  ),
  const AchievementDefinition(
    id: AchievementIds.timeKeeper,
    title: 'سيد الوقت',
    subtitle: 'اقضي 5 ساعات في القراءة',
    icon: Icons.timer_rounded,
    accent: Colors.indigoAccent,
    requiredCount: 18000,
  ),
  const AchievementDefinition(
    id: AchievementIds.collector,
    title: 'جامع الكتب',
    subtitle: 'احفظ 10 كتب في مكتبتك',
    icon: Icons.bookmark_added_rounded,
    accent: Colors.amber,
    requiredCount: 10,
  ),
];
