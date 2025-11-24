import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reader_app/core/user_statistics.dart';
import 'package:reader_app/providers/user_provider.dart';
import 'package:reader_app/services/statistics_service.dart';
import 'package:reader_app/widgets/profile/section_title.dart';
import 'package:reader_app/widgets/profile/stats/stat_tile.dart';
import 'package:reader_app/widgets/profile/stats/favorite_genres_card.dart';
// import 'package:reader_app/widgets/profile/analytics_dashboard.dart'; // Temporarily disabled

class ProfileStats extends StatelessWidget {
  const ProfileStats({super.key});

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);
    final userId = userProvider.user?.id;

    if (userId == null) {
      return const SizedBox.shrink();
    }

    return FutureBuilder<UserStatistics>(
      future: StatisticsService.getUserStatistics(userId),
      builder: (context, snapshot) {
        final stats = snapshot.data ?? UserStatistics();

        final tiles = [
          StatTile(
            icon: Icons.article_outlined,
            iconColor: Colors.green,
            value: '${stats.totalPagesRead}',
            label: 'الصفحات المقروءة',
          ),
          StatTile(
            icon: Icons.menu_book_outlined,
            iconColor: Colors.blue,
            value: '${stats.totalBooksRead}',
            label: 'الكتب المقروءة',
          ),
          StatTile(
            icon: Icons.star_border_rounded,
            iconColor: Colors.amber,
            value: '${stats.totalCategoriesRead}',
            label: 'عدد الانواع',
          ),
          StatTile(
            icon: Icons.access_time,
            iconColor: Colors.purple,
            value: stats.formattedReadingTime,
            label: 'ساعات القراءة',
          ),
          StatTile(
            icon: Icons.person_add_alt_1_outlined,
            iconColor: Colors.indigo,
            value: '${stats.currentStreak}',
            label: 'السلسلة الحالية',
          ),
          StatTile(
            icon: Icons.person_outline,
            iconColor: Colors.pink,
            value: '${stats.longestStreak}',
            label: 'أطول سلسلة',
          ),
        ];

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Firebase Analytics Dashboard - Temporarily disabled
            // const AnalyticsDashboard(),
            // const SizedBox(height: 30),
            
            // Original Stats
            const SectionTitle(title: 'إحصائيات القراءة'),
            const SizedBox(height: 12),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: tiles.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                // Make tiles taller to avoid overflow with large content
                childAspectRatio: 1.1,
              ),
              itemBuilder: (context, index) => tiles[index],
            ),
            const SizedBox(height: 20),
            FavoriteGenresCard(genres: defaultGenres()),
          ],
        );
      },
    );
  }
}
