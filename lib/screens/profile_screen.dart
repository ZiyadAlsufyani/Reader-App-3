import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reader_app/providers/user_provider.dart';
import 'package:reader_app/screens/login_screen.dart';
import 'package:reader_app/widgets/profile/activity_graph.dart';
import 'package:reader_app/widgets/profile/pages_selection_bar.dart';
import 'package:reader_app/widgets/profile/theme_mode_toggle.dart';
import 'package:reader_app/widgets/profile/profile_header.dart';
import 'package:reader_app/widgets/profile/reading_progress_indicator.dart';
import 'package:reader_app/widgets/profile/section_title.dart';
import 'package:reader_app/Network/auth/auth_service.dart';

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
      case 0: // Account
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            SectionTitle(title: 'معلومات الحساب'),
            ProfileHeader(),
            SizedBox(height: 20),
          ],
        );
      case 1: // Stats
        return Column(
          children: const [
            SectionTitle(title: 'إحصائيات القراءة'),
            ReadingProgressIndicator(),
            SizedBox(height: 20),
            SectionTitle(title: 'التقرير الشهري'),
            MonthlyActivityGraph(),
          ],
        );
      case 2: // Achievements
        return Column(
          children: const [
            SectionTitle(title: 'الإنجازات'),
            // TODO: Add achievements widgets here
            SizedBox(
                height: 100, child: Center(child: Text("🏆 Coming soon!"))),
          ],
        );
      case 3: // Settings
        return Column(
          children: [
            const SectionTitle(title: 'الإعدادات'),
            const ThemeModeToggle(),
            const SizedBox(height: 20),
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                onPressed: _logout,
                child: const Text('تسجيل الخروج'),
              ),
            ),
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
        preferredSize: const Size.fromHeight(70),
        child: AppBar(
          elevation: 0,
          centerTitle: true,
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
