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
    return Expanded(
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
              color: selectedIndex == index
                  ? Theme.of(context).iconTheme.color
                  : Theme.of(context).textTheme.bodyMedium?.color,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                color: selectedIndex == index
                    ? Theme.of(context).iconTheme.color
                    : Theme.of(context).textTheme.bodyMedium?.color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
