import 'package:flutter/material.dart';
import 'package:reader_app/widgets/profile/pages_selection_bar.dart';
import 'package:reader_app/widgets/profile/section_title.dart';

// import the existing subpages
import 'package:reader_app/widgets/profile/settings/profile_settings_page.dart';
import 'package:reader_app/widgets/profile/achievements/profile_achiev_page.dart';
import 'package:reader_app/widgets/profile/overview/profile_overview_page.dart';
import 'package:reader_app/widgets/profile/stats/profile_stats_page.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Track the selected tab index, default to 0 (Account)
  int selectedTabIndex = 0;

  // Screen tracking now handled automatically by FirebaseAnalyticsObserver

  // Method to build the content area based on selected tab
  Widget _buildContent() {
    switch (selectedTabIndex) {
      case 0: // Overview
        return const ProfileOverviewPage();
      case 1: // Stats
        return const ProfileStats();
      case 2: // Achievements
        return const ProfileAchievementsPage();
      case 3: // Settings
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionTitle(title: 'الإعدادات'),
            const SizedBox(height: 12),
            ProfileSettingsPage(),
          ],
        );
      default:
        return const SizedBox.shrink();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // App bar with title
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(48),
        child: AppBar(
          elevation: 0,
          centerTitle: true,
          shape: Border(
            bottom: BorderSide(
              color: Theme.of(context).dividerColor,
              width: .5,
            ),
          ),
          title: const Text(
            'ومضة',
          ),
        ),
      ),
      // Content area with selection bar and dynamic content
      body: Column(
        children: [
          // Call the pages selection bar
          Container(
            padding: const EdgeInsets.only(top: 16, left: 24, right: 24),
            child: PagesSelectionBar(
              selectedIndex: selectedTabIndex,
              onTabSelected: (index) {
                setState(() => selectedTabIndex = index);
              },
            ),
          ),
          // The content area that changes based on selected tab
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: _buildContent(),
            ),
          ),
        ],
      ),
    );
  }
}
