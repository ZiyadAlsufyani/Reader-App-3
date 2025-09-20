import 'package:flutter/material.dart';

class PagesSelectionBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onTabSelected;

  const PagesSelectionBar({
    super.key,
    required this.selectedIndex,
    required this.onTabSelected,
  });

  @override
  Widget build(BuildContext context) {
    // A horizontal bar with 4 icons to select profile sections
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.only(
          bottomRight: Radius.circular(24),
          bottomLeft: Radius.circular(24),
        ),
        color: Theme.of(context).appBarTheme.backgroundColor,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        // 4 options for profile sections
        children: [
          _iconButton(context, Icons.grid_view_rounded, 0, 'نظرة عامة'),
          _iconButton(context, Icons.stacked_line_chart_rounded, 1, 'إحصائيات'),
          _iconButton(context, Icons.star_border_outlined, 2, 'إنجازات'),
          _iconButton(context, Icons.settings_outlined, 3, 'إعدادات'),
        ],
      ),
    );
  }

  // A button with an icon, label, colors logic based on selectedIndex
  Widget _iconButton(
      BuildContext context, IconData icon, int index, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(24),
            bottomRight: Radius.circular(24),
          ),
          // Change container background color based on selection
          color: selectedIndex == index
              ? Theme.of(context).primaryColor
              : Colors.transparent,
        ),
        child: InkWell(
          onTap: () => (index != selectedIndex) ? onTabSelected(index) : null,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 36,
                shadows: [
                  Shadow(
                    color: const Color.fromARGB(50, 0, 0, 0),
                    offset: Offset(0, 2),
                    blurRadius: 8,
                  )
                ],
                // Change icon color based on selection
                color: selectedIndex == index
                    ? Colors.white
                    : Theme.of(context).textTheme.bodyMedium?.color,
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  // Change text color based on selection
                  color: selectedIndex == index
                      ? Colors.white
                      : Theme.of(context).textTheme.bodyMedium?.color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
