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
  // Default to HomeScreen
  int _selectedIndex = 0;

  // List of pages corresponding to each tab
  final List<Widget> _pages = const [
    HomeScreen(),
    LibraryScreen(),
    ExploreScreen(),
    ProfileScreen(),
  ];

  // Method to handle tab selection
  void _onTabSelected(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Content area, uses IndexedStack to maintain state of each page
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      // Bottom navigation bar, doesn't need to be rebuilt on state change
      bottomNavigationBar: CustomBottomAppBar(
        selectedIndex: _selectedIndex,
        onTabSelected: _onTabSelected,
      ),
    );
  }
}
