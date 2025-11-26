import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reader_app/Network/API/api_service.dart';
import 'package:reader_app/models/achievement_definition.dart';
import 'package:reader_app/providers/user_provider.dart';
import 'package:reader_app/widgets/profile/achievements/achievement_card.dart';
import 'package:reader_app/widgets/profile/section_title.dart';

class ProfileAchievementsPage extends StatefulWidget {
  const ProfileAchievementsPage({super.key});

  @override
  State<ProfileAchievementsPage> createState() =>
      _ProfileAchievementsPageState();
}

class _ProfileAchievementsPageState extends State<ProfileAchievementsPage> {
  Set<String> _unlockedIds = {};
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchAchievements();
  }

  Future<void> _fetchAchievements() async {
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    final userId = userProvider.user?.id;

    if (userId != null) {
      try {
        final achievements = await ApiService.listAchievementsByUser(userId);
        if (mounted) {
          setState(() {
            _unlockedIds = achievements
                .where((a) => a != null)
                .map((a) => a!.name)
                .toSet();
            _isLoading = false;
          });
        }
      } catch (e) {
        debugPrint('Error fetching achievements: $e');
        if (mounted) {
          setState(() {
            _isLoading = false;
          });
        }
      }
    } else {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle(title: 'إنجازاتك'),
        const SizedBox(height: 12),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: achievementDefinitions.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            mainAxisExtent: 230,
          ),
          itemBuilder: (context, i) {
            final def = achievementDefinitions[i];
            final isUnlocked = _unlockedIds.contains(def.id);
            return AchievementCard(
              icon: def.icon,
              title: def.title,
              subtitle: def.subtitle,
              unlocked: isUnlocked,
              accent: def.accent,
            );
          },
        ),
      ],
    );
  }
}
