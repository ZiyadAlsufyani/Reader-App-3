import 'package:flutter/material.dart';
import 'package:reader_app/core/constants/constants.dart';
import 'package:reader_app/widgets/common/bottom_app_bar.dart';
import 'package:reader_app/widgets/profile/activity_graph.dart.dart';
import 'package:reader_app/widgets/profile/theme_mode_toggle.dart';
import 'package:reader_app/widgets/profile/profile_header.dart';
import 'package:reader_app/widgets/profile/reading_progress_indicator.dart';
import 'package:reader_app/widgets/profile/section_title.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('الملف الشخصي'),
        backgroundColor: Constants.bookBackgroundColor,
        iconTheme: IconThemeData(
          color: Constants.mainTextColor,
        ),
        titleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Constants.mainTextColor,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            ProfileHeader(),
            SizedBox(height: 20),
            SectionTitle(title: 'الوضع'),
            ThemeModeToggle(),
            SizedBox(height: 20),
            SectionTitle(title: 'ْعملية القراءة'),
            ReadingProgressIndicator(),
            SizedBox(height: 20),
            SectionTitle(title: 'التقرير الشهري'),
            MonthlyActivityGraph(),
          ],
        ),
      ),
      bottomNavigationBar: const CustomBottomAppBar(selectedIndex: 3),
    );
  }
}
