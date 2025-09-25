import 'package:flutter/material.dart';

class AchievementCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool unlocked;
  final Color accent; // used for icon and border when unlocked

  const AchievementCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.unlocked,
    required this.accent,
  });

  @override
  Widget build(BuildContext context) {
    // return a card with an icon, title, subtitle, and
    // different styles based on unlocked status
    return Card(
      // Card style
      elevation: 0,
      color: Theme.of(context).cardColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: BorderSide(
            color: unlocked ? accent : Theme.of(context).dividerColor,
            width: 1),
      ),
      // Card content
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        // three elements in a column: icon, title, subtitle
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // First element: icon inside a circle
            CircleAvatar(
              radius: 26,
              backgroundColor: unlocked
                  ? accent.withValues(alpha: 0.18)
                  : Theme.of(context).dividerColor.withValues(alpha: 0.2),
              child: Icon(icon,
                  color: unlocked ? accent : Theme.of(context).disabledColor,
                  size: 24),
            ),
            // Space
            const SizedBox(height: 16),
            // Second element: title
            Text(title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: unlocked
                          ? Theme.of(context).textTheme.titleMedium?.color
                          : Theme.of(context).disabledColor,
                    ),
                textAlign: TextAlign.center),
            // Space
            const SizedBox(height: 8),
            // Third element: subtitle
            Text(
              subtitle,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: unlocked
                        ? Theme.of(context).textTheme.bodySmall?.color
                        : Theme.of(context).disabledColor,
                  ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
