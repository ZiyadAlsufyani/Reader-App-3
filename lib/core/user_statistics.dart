class UserStatistics {
  final int totalBooksRead;
  final int totalReadingTimeSeconds;
  final int currentStreak;
  final int longestStreak;
  final int totalPagesRead;
  final int totalCategoriesRead;
  final int totalSavedBooks;
  final List<GenreStat> genreStats;

  UserStatistics({
    this.totalBooksRead = 0,
    this.totalReadingTimeSeconds = 0,
    this.currentStreak = 0,
    this.longestStreak = 0,
    this.totalPagesRead = 0,
    this.totalCategoriesRead = 0,
    this.totalSavedBooks = 0,
    this.genreStats = const [],
  });

  String get formattedReadingTime {
    final duration = Duration(seconds: totalReadingTimeSeconds);
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    return '${hours}h ${minutes}m';
  }
}

class GenreStat {
  final String name;
  final int count;
  final double percentage;

  GenreStat({
    required this.name,
    required this.count,
    required this.percentage,
  });
}
