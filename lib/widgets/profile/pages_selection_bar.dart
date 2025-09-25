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
    return LayoutBuilder(
      builder: (context, constraints) {
        final labels = ['نظرة عامة', 'إحصائيات', 'إنجازات', 'إعدادات'];
        final double itemWidth = constraints.maxWidth / 4;
        // Reverse the index mapping so selection matches reversed order
        int reverseIndex(int i) => labels.length - 1 - i;

        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(24),
              bottomRight: Radius.circular(24),
            ),
            color: Theme.of(context).appBarTheme.backgroundColor,
          ),
          child: Stack(
            children: [
              // This is the animated background
              AnimatedPositioned(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                left: itemWidth * reverseIndex(selectedIndex),
                top: 0,
                bottom: 0,
                width: itemWidth,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(24),
                      bottomRight: Radius.circular(24),
                    ),
                    color: Theme.of(context).primaryColor,
                  ),
                ),
              ),
              // This is the row of selectable buttons on top
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _iconButton(context, Icons.grid_view_rounded, 0, 'نظرة عامة'),
                  _iconButton(
                      context, Icons.stacked_line_chart_rounded, 1, 'إحصائيات'),
                  _iconButton(
                      context, Icons.star_border_outlined, 2, 'إنجازات'),
                  _iconButton(context, Icons.settings_outlined, 3, 'إعدادات'),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _iconButton(
      BuildContext context, IconData icon, int index, String label) {
    // The individual button no longer has its own background color
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: InkWell(
          onTap: () => (index != selectedIndex) ? onTabSelected(index) : null,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 36,
                shadows: const [
                  Shadow(
                    color: Color.fromARGB(50, 0, 0, 0),
                    offset: Offset(0, 2),
                    blurRadius: 8,
                  )
                ],
                // The icon color is now based on selection
                color: selectedIndex == index
                    ? Colors.white
                    : Theme.of(context).textTheme.bodyMedium?.color,
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  // The text color is now based on selection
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
