import 'package:flutter/material.dart';
import 'package:reader_app/screens/library_screen.dart';
import 'package:reader_app/screens/main_menu_screen.dart';
import 'package:reader_app/screens/profilePage.dart';

class NavigationB extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      // backgroundColor: Colors.transparent,
      // elevation: 0,
      selectedFontSize: 16, // selected label size
      unselectedFontSize: 14, // unselected label size
      iconSize: 30,
      items: const <BottomNavigationBarItem>[
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: '',
          backgroundColor: Color(0x00000000000),
        ),
        BottomNavigationBarItem(
            icon: Icon(Icons.group),
            label: 'Community',
            backgroundColor: Color(0x0000000000)),
        BottomNavigationBarItem(
          icon: Icon(Icons.library_books),
          label: 'Library',
          backgroundColor: Color(0x0000000000),
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: '',
          backgroundColor: Color(0x0000000000),
        ),
      ],
    );
  }
}
