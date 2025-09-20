import 'package:flutter/material.dart';

class FavoriteGenresCard extends StatelessWidget {
  final List<GenreData> genres;
  const FavoriteGenresCard({super.key, required this.genres});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Theme.of(context).cardColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: Theme.of(context).dividerColor, width: 1.2),
      ),
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 4),
              child: Text('الأنواع المفضلة',
                  style: Theme.of(context).textTheme.titleMedium),
            ),
            const SizedBox(height: 12),
            ...genres.map((g) => _GenreRow(genre: g)),
          ],
        ),
      ),
    );
  }
}

class _GenreRow extends StatelessWidget {
  final GenreData genre;
  const _GenreRow({required this.genre});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).primaryColor;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Row(
        children: [
          SizedBox(
            width: 32,
            child: Text('${genre.count}',
                style: Theme.of(context).textTheme.bodySmall),
          ),
          const SizedBox(width: 8),
          Expanded(
            child:
                Text(genre.name, style: Theme.of(context).textTheme.bodyMedium),
          ),
          const SizedBox(width: 12),
          Expanded(
            flex: 3,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: genre.progress,
                minHeight: 8,
                color: color,
                backgroundColor:
                    Theme.of(context).dividerColor.withValues(alpha: 0.5),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class GenreData {
  final String name;
  final int count;
  final double progress;
  const GenreData(
      {required this.name, required this.count, required this.progress});
}

// Helper factory to build default data easily
List<GenreData> defaultGenres() => const [
      GenreData(name: 'الأدب', count: 45, progress: 0.95),
      GenreData(name: 'الغموض', count: 28, progress: 0.65),
      GenreData(name: 'الرومانسية', count: 21, progress: 0.55),
      GenreData(name: 'الخيال العلمي', count: 18, progress: 0.50),
      GenreData(name: 'السيرة الذاتية', count: 14, progress: 0.42),
      GenreData(name: 'أخرى', count: 16, progress: 0.35),
    ];
