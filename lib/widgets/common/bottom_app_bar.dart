import 'package:flutter/material.dart';
import '../../core/constants/constants.dart';
import '../../screens/main_menu_screen.dart';
import '../../screens/library_screen.dart';
// import '../screens/EXPLORE_SCREEN.DART'; TODO: explore page

class CustomBottomAppBar extends StatelessWidget {
  final int selectedIndex;

  const CustomBottomAppBar({
    super.key,
    required this.selectedIndex,
  });

  void _navigate(BuildContext context, int index) {
    final isSelected = index == selectedIndex;

    if (!isSelected) {
      switch (index) {
        case 0:
          Navigator.pushReplacement(context,
              MaterialPageRoute(builder: (context) => const MainMenuPage()));
          break;
        case 1:
          Navigator.pushReplacement(context,
              MaterialPageRoute(builder: (context) => const LibraryScreen()));
          break;
        // case 2:
        //   target = const ExplorePage();
        //   break;

        default:
          return;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      color: Colors.white,
      shape: const CircularNotchedRectangle(),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _iconButton(context, Icons.book, 1),
          _iconButton(context, Icons.home, 0),
          _iconButton(context, Icons.explore, 2),
        ],
      ),
    );
  }

  Widget _iconButton(context, IconData icon, int caseNumber) {
    return Expanded(
        child: InkWell(
            onTap: () => _navigate(context, caseNumber),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  icon,
                  size: 36,
                  color: selectedIndex == caseNumber
                      ? Constants.primaryButtonColor
                      : Constants.sideButtonColor,
                )
              ],
            )));
  }
}
