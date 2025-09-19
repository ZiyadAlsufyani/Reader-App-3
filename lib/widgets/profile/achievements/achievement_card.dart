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
    final cardColor = Theme.of(context).cardColor;
    final borderColor = unlocked ? accent : Theme.of(context).dividerColor;
    final iconBg = unlocked
        ? accent.withValues(alpha: 0.18)
        : Theme.of(context).dividerColor.withValues(alpha: 0.2);
    final iconColor = unlocked ? accent : Theme.of(context).disabledColor;
    final titleStyle = Theme.of(context).textTheme.titleMedium?.copyWith(
          color: unlocked
              ? Theme.of(context).textTheme.titleMedium?.color
              : Theme.of(context).disabledColor,
        );
    final subtitleStyle = Theme.of(context).textTheme.bodySmall?.copyWith(
          color: unlocked
              ? Theme.of(context).textTheme.bodySmall?.color
              : Theme.of(context).disabledColor,
        );

    return Card(
      elevation: 0,
      color: cardColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: BorderSide(color: borderColor, width: 1.2),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 26,
              backgroundColor: iconBg,
              child: Icon(icon, color: iconColor, size: 24),
            ),
            const SizedBox(height: 16),
            Text(title, style: titleStyle, textAlign: TextAlign.center),
            const SizedBox(height: 8),
            Text(
              subtitle,
              style: subtitleStyle,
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
