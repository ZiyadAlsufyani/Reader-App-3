import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reader_app/providers/user_provider.dart';
import 'package:reader_app/screens/profile_screen.dart';

class MainHeader extends StatelessWidget {
  const MainHeader({super.key});

  @override
  Widget build(BuildContext context) {
    String? name = Provider.of<UserProvider>(context).user?.givenName ?? 'زائر';
    // int? dailyStreak = Provider.of<UserProvider>(context).user?.dailyStreak;
    int? dailyStreak = 11;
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

    return Align(
      alignment: Alignment.topRight,
      child: GestureDetector(
        onTap: () {
          Navigator.push(context,
              MaterialPageRoute(builder: (context) => const ProfileScreen()));
        },
        child: Container(
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary,
            borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(28),
                bottomRight: Radius.circular(28)),
            boxShadow: [
              BoxShadow(
                color: const Color.fromARGB(50, 0, 0, 0),
                blurRadius: 2,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          padding: const EdgeInsets.only(top: 24, bottom: 24, right: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  // const CircleAvatar(
                  //   radius: 26,
                  //   backgroundColor: Color.fromARGB(255, 128, 128, 128),
                  //   // backgroundImage: TODO: bring user's avatar
                  // ),
                  Container(
                    margin: const EdgeInsets.only(right: 16, top: 32),
                    child: Text(
                      'أهلاً بعودتك يا $name,',
                      style: Theme.of(context).textTheme.headlineLarge,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Container(
                margin: const EdgeInsets.only(right: 16, top: 8),
                child: Text(
                  dailyStreakString,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              SizedBox(height: 20),
              Center(
                child: Icon(
                  Icons.keyboard_double_arrow_down_rounded,
                  size: 16,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
