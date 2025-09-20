import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reader_app/providers/user_provider.dart';
import 'package:reader_app/screens/login_screen.dart';
import 'package:reader_app/widgets/profile/pages_selection_bar.dart';
import 'package:reader_app/widgets/profile/section_title.dart';
import 'package:reader_app/Network/auth/auth_service.dart';
import 'package:reader_app/widgets/profile/overview/profile_overview.dart';
import 'package:reader_app/widgets/profile/stats/profile_stats.dart';
import 'package:reader_app/widgets/profile/achievements/achievements_grid.dart';
import 'package:reader_app/widgets/profile/settings/settings_list.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int selectedTabIndex = 0; // 0 = Account (default)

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
            SettingsList(onLogout: _logout),
          ],
        );
      default:
        return const SizedBox.shrink();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
          title: Text(
            'ومضة',
          ),
          shape: Border(
            bottom: BorderSide(
              color: Theme.of(context).dividerColor,
              width: 0.5,
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          // Tabs selection bar with margin
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 24),
            child: PagesSelectionBar(
              selectedIndex: selectedTabIndex,
              onTabSelected: (index) {
                setState(() => selectedTabIndex = index);
              },
            ),
          ),
          // Content area
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: _buildContent(),
            ),
          ),
        ],
      ),
    );
  }
}
