import 'package:flutter/material.dart';
import 'package:reader_app/widgets/profile/section_title.dart';
import 'package:reader_app/widgets/profile/stats/stat_tile.dart';
import 'package:reader_app/widgets/profile/stats/favorite_genres_card.dart';
// import 'package:reader_app/widgets/profile/analytics_dashboard.dart';

class ProfileStats extends StatelessWidget {
  const ProfileStats({super.key});

  @override
  Widget build(BuildContext context) {
    final tiles = [
      const StatTile(
        icon: Icons.article_outlined,
        iconColor: Colors.green,
        value: '32,847',
        label: 'الصفحات المقروءة',
      ),
      const StatTile(
        icon: Icons.menu_book_outlined,
        iconColor: Colors.blue,
        value: '142',
        label: 'الكتب المقروءة',
      ),
      // const StatTile(
      //   icon: Icons.star_border_rounded,
      //   iconColor: Colors.amber,
      //   value: '8',
      //   label: 'المراجعات',
      // ),
      const StatTile(
        icon: Icons.access_time,
        iconColor: Colors.purple,
        value: '1,284',
        label: 'ساعات القراءة',
      ),
      // const StatTile(
      //   icon: Icons.person_add_alt_1_outlined,
      //   iconColor: Colors.indigo,
      //   value: '18',
      //   label: 'المتابعة',
      // ),
      // const StatTile(
      //   icon: Icons.person_outline,
      //   iconColor: Colors.pink,
      //   value: '24',
      //   label: 'المتابِعين',
      // ),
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
  }
}
