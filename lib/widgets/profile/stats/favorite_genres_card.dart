import 'package:flutter/material.dart';
import 'package:reader_app/core/user_statistics.dart';

class FavoriteGenresCard extends StatelessWidget {
  final List<GenreStat> genres;
  const FavoriteGenresCard({super.key, required this.genres});

  @override
  Widget build(BuildContext context) {
    if (genres.isEmpty) {
      return const SizedBox.shrink();
    }
    return Card(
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
  final GenreStat genre;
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
                value: genre.percentage,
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


