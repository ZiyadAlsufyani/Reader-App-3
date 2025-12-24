import 'package:flutter/material.dart';

class CustomBottomAppBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onTabSelected;

  const CustomBottomAppBar({
    super.key,
    required this.selectedIndex,
    required this.onTabSelected,
  });

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      child: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(
              color: Theme.of(context).dividerColor,
              width: 1,
            ),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _iconButton(context, Icons.home_outlined, 0, 'الرئيسية'),
            _iconButton(context, Icons.book_outlined, 1, 'مكتبتي'),
            _iconButton(context, Icons.explore_outlined, 2, 'إستكشاف'),
            _iconButton(context, Icons.person_outlined, 3, 'الملف الشخصي'),
          ],
        ),
      ),
    );
  }

  Widget _iconButton(
      BuildContext context, IconData icon, int index, String label) {
    final isSelected = selectedIndex == index;
    final targetColor = isSelected
        ? Theme.of(context).iconTheme.color
        : Theme.of(context).textTheme.bodyMedium?.color;

    return Expanded(
      child: InkWell(
        onTap: () => (index != selectedIndex) ? onTabSelected(index) : null,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TweenAnimationBuilder<Color?>(
              duration: const Duration(milliseconds: 200),
              tween: ColorTween(end: targetColor),
              builder: (context, color, child) {
                return AnimatedScale(
                  scale: isSelected ? 1.2 : 1.0,
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeInOut,
                  child: Icon(
                    icon,
                    size: 36,
                    color: color,
                    shadows: const [
                      Shadow(
                        color: Color.fromARGB(50, 0, 0, 0),
                        offset: Offset(0, 2),
                        blurRadius: 8,
                      )
                    ],
                  ),
                );
              },
            ),
            const SizedBox(height: 4),
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 200),
              style: TextStyle(
                fontSize: 13,
                color: targetColor,
                fontFamily: Theme.of(context).textTheme.bodyMedium?.fontFamily,
              ),
              child: Text(label),
            ),
          ],
        ),
      ),
    );
  }
}
