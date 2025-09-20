import 'package:flutter/material.dart';
import 'package:reader_app/widgets/profile/profile_header.dart';
import 'package:reader_app/widgets/profile/section_title.dart';

class ProfileAccountPage extends StatelessWidget {
  const ProfileAccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        SectionTitle(title: 'معلومات الحساب'),
        ProfileHeader(),
      ],
    );
  }
}
