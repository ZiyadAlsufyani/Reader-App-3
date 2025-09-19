import 'package:flutter/material.dart';
import 'package:reader_app/widgets/profile/theme_mode_toggle.dart';

class SettingsList extends StatelessWidget {
  final VoidCallback? onLogout;
  const SettingsList({super.key, this.onLogout});

  @override
  Widget build(BuildContext context) {
    final cardColor = Theme.of(context).cardColor;
    final divider = Divider(height: 1, color: Theme.of(context).dividerColor);
    final items = [
      _SettingsItem(
        icon: Icons.notifications_none_rounded,
        label: 'الإشعارات',
        onTap: () {},
      ),
      _SettingsItem(
        icon: Icons.bookmark_border_rounded,
        label: 'تفضيلات القراءة',
        onTap: () {},
      ),
      _SettingsItem(
        icon: Icons.person_outline,
        label: 'الخصوصية',
        onTap: () {},
      ),
      _SettingsItem(
        icon: Icons.help_outline,
        label: 'المساعدة والدعم',
        onTap: () {},
      ),
    ];

    return Card(
      color: cardColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: Theme.of(context).dividerColor, width: 1.2),
      ),
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          children: [
            ...List.generate(
                items.length,
                (i) => Column(
                    children: [items[i], if (i < items.length - 1) divider])),
            const SizedBox(height: 8),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: ThemeModeToggle(),
            ),
            divider,
            _SettingsItem(
              icon: Icons.logout,
              label: 'تسجيل الخروج',
              onTap: onLogout,
              color: Colors.red,
            ),
          ],
        ),
      ),
    );
  }
}

class _SettingsItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  final Color? color;
  const _SettingsItem(
      {required this.icon, required this.label, this.onTap, this.color});

  @override
  Widget build(BuildContext context) {
    final textColor = color ?? Theme.of(context).textTheme.bodyMedium?.color;
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        child: Row(
          children: [
            Icon(icon, color: textColor, size: 22),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                label,
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(color: textColor),
              ),
            ),
            Icon(Icons.chevron_left,
                color: Theme.of(context).dividerColor, size: 22),
          ],
        ),
      ),
    );
  }
}
