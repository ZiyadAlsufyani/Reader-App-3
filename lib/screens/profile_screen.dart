import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reader_app/providers/user_provider.dart';
import 'package:reader_app/screens/login_screen.dart';
import 'package:reader_app/widgets/profile/pages_selection_bar.dart';
import 'package:reader_app/widgets/profile/section_title.dart';
import 'package:reader_app/Network/auth/auth_service.dart';
// import 'package:reader_app/services/screen_analytics_mixin.dart'; // No longer needed with FirebaseAnalyticsObserver

// import the existing subpages
import 'package:reader_app/widgets/profile/profile_settings_page.dart';
import 'package:reader_app/widgets/profile/achievements/achievements_grid.dart';
import 'package:reader_app/widgets/profile/overview/profile_overview.dart';
import 'package:reader_app/widgets/profile/stats/profile_stats.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Track the selected tab index, default to 0 (Account)
  int selectedTabIndex = 0;

  // Screen tracking now handled automatically by FirebaseAnalyticsObserver

  // Method to handle user logout
  Future<void> _logout() async {
    try {
      await signOutCurrentUser();
      if (mounted) {
        Provider.of<UserProvider>(context, listen: false).clearUser();
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (_) => const LoginScreen()),
          (route) => false,
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('حدث خطأ أثناء تسجيل الخروج')),
        );
      }
    }
  }

  // Method to build the content area based on selected tab
  Widget _buildContent() {
    switch (selectedTabIndex) {
      case 0: // Overview
        return const ProfileOverview();
      case 1: // Stats
        return const ProfileStats();
      case 2: // Achievements
        return const AchievementsGrid();
      case 3: // Settings
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionTitle(title: 'الإعدادات'),
            const SizedBox(height: 12),
            ProfileSettingsPage(onLogout: _logout),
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
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              if (Navigator.of(context).canPop()) {
                Navigator.of(context).pop();
              } else {
                Navigator.of(context).pushReplacementNamed('/');
              }
            },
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
            margin: const EdgeInsets.symmetric(horizontal: 24),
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
