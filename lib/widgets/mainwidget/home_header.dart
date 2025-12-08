import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reader_app/models/User.dart';
import 'package:reader_app/providers/user_provider.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    // Fetch user data and theme image from their Providers
    User? user = Provider.of<UserProvider>(context).user;
    // String themeImage = Provider.of<ThemeProvider>(context).themeImage;
    // fetch the user's given name and daily streak, with default values if null
    String? name = user?.givenName ?? 'زائر';
    int? dailyStreak = user?.dailyStreak;

    // Determine the daily streak message based on the number of consecutive days
    String dailyStreakString = 'عد غداً لتبدأ سلسلة القراءة المتواصلة';
    if (dailyStreak == null || dailyStreak == 0) {
      dailyStreakString = 'عد غداً لتبدأ سلسلة القراءة المتواصلة';
    } else if (dailyStreak == 1) {
      dailyStreakString = 'يوم واحد قراءة متواصلة.';
    } else if (dailyStreak == 2) {
      dailyStreakString = 'ثاني يوم قراءة متواصلة ✨';
    } else if (dailyStreak >= 3 && dailyStreak <= 10) {
      dailyStreakString = '$dailyStreak أيام قراءة متواصلة 🔥';
    } else if (dailyStreak > 10) {
      dailyStreakString = '$dailyStreak يوم قراءة متواصلة 🔥🔥🔥';
    }

    final backgroundColor = Theme.of(context).colorScheme.primary;

    return Align(
      alignment: Alignment.topRight,
      child: Container(
        height: MediaQuery.of(context).size.height * 0.45, // responsive height
        width: double.infinity,
        decoration: BoxDecoration(
          color: backgroundColor,
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Background image
            // Image.asset(
            //   themeImage,
            //   fit: BoxFit.cover,
            // ),
            // Foreground content
            Padding(
              padding: const EdgeInsets.only(top: 28, right: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 32),
                  Text(
                    'أهلاً بعودتك يا $name,',
                    style: Theme.of(context).textTheme.headlineLarge,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    dailyStreakString,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
