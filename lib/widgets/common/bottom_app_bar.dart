import 'package:flutter/material.dart';
import 'package:reader_app/screens/main_screen.dart';
import 'package:reader_app/screens/profile_screen.dart';
import '../../core/constants/constants.dart';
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
        target = const MainScreen();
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
