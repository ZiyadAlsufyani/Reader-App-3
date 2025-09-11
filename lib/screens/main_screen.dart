import 'package:flutter/material.dart';
import 'package:reader_app/screens/explore_screen.dart';
import 'package:reader_app/screens/home_screen.dart';
import 'package:reader_app/screens/profile_screen.dart';
import 'package:reader_app/screens/library_screen.dart';
import 'package:reader_app/widgets/common/bottom_app_bar.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainScreen> {
  int _selectedIndex = 0; // Default to HomeScreen

  final List<Widget> _pages = const [
    HomeScreen(),
    LibraryScreen(),
    ExploreScreen(),
    ProfileScreen(),
  ];

  void _onTabSelected(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: CustomBottomAppBar(
        selectedIndex: _selectedIndex,
        onTabSelected: _onTabSelected,
      ),
    );
  }
}
