import 'package:flutter/material.dart';
import 'package:reader_app/screens/profilePage.dart';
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
    Widget target;
    switch (index) {
      case 0:
        target = const MainMenuPage();
        break;
      case 1:
        target = const LibraryScreen();
        break;
      // case 2:
      //   target = const ExplorePage();
      //   break;
      default:
        return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => target),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      color: Colors.white,
      shape: const CircularNotchedRectangle(),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          IconButton(
            iconSize: 36,
            icon: Icon(
              Icons.book,
              color: selectedIndex == 1
                  ? Constants.primaryButtonColor
                  : Constants.sideButtonColor,
            ),
            onPressed: () => _navigate(context, 1),
          ),
          IconButton(
            iconSize: 36,
            icon: Icon(
              Icons.home,
              color: selectedIndex == 0
                  ? Constants.primaryButtonColor
                  : Constants.sideButtonColor,
            ),
            onPressed: () => _navigate(context, 0),
          ),
          IconButton(
            iconSize: 36,
            icon: Icon(
              Icons.explore,
              color: selectedIndex == 2
                  ? Constants.primaryButtonColor
                  : Constants.sideButtonColor,
            ),
            onPressed: () => _navigate(context, 2),
          ),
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
