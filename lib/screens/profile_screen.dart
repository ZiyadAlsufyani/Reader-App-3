import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reader_app/providers/user_provider.dart';
import 'package:reader_app/screens/login_screen.dart';
import 'package:reader_app/widgets/common/bottom_app_bar.dart';
import 'package:reader_app/widgets/profile/activity_graph.dart.dart';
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
  // this function is used to log out the user and clear the user data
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false, // Removes the back button
        title: Text('الملف الشخصي'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionTitle(title: 'معلومات الحساب'),
            const ProfileHeader(),
            const SizedBox(height: 20),
            const SectionTitle(title: 'الوضع'),
            const ThemeModeToggle(),
            const SizedBox(height: 20),
            const SectionTitle(title: 'عملية القراءة'),
            const ReadingProgressIndicator(),
            const SizedBox(height: 20),
            const SectionTitle(title: 'التقرير الشهري'),
            const MonthlyActivityGraph(),
            const SizedBox(height: 20),
            // button to log out the user
            Center(
                child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                    ),
                    onPressed: _logout,
                    child: const Text(
                      'تسجيل الخروج',
                    ))),
          ],
        ),
      ),
      bottomNavigationBar: const CustomBottomAppBar(selectedIndex: 3),
    );
  }
}
