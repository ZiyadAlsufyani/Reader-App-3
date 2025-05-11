import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reader_app/providers/user_provider.dart';
import 'package:reader_app/screens/profile_screen.dart';

class MainHeader extends StatelessWidget {
  const MainHeader({super.key});

  @override
  Widget build(BuildContext context) {
    String? name = Provider.of<UserProvider>(context).user?.givenName ?? 'زائر';
    int? dailyStreak = Provider.of<UserProvider>(context).user?.dailyStreak;
    // define the dailyStreakString variable
    String dailyStreakString = 'عد غداً لتبدأ سلسلة القراءة المتواصلة';
    // check if dailyStreak is null or 0, then set the string accordingly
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
        // navigate to profile screen when tapped on whole profile section
        onTap: () {
          Navigator.push(context,
              MaterialPageRoute(builder: (context) => const ProfileScreen()));
        },
        // profile section decoration using container with shadow and rounded corners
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
          // profile section content with welcome, streak message, and icon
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
                  // container with welcome message and user's name
                  Container(
                    margin: const EdgeInsets.only(right: 16, top: 32),
                    child: Text(
                      'أهلاً بعودتك يا $name,',
                      style: Theme.of(context).textTheme.headlineLarge,
                    ),
                  ),
                ],
              ),
              // space between welcome message and streak message
              SizedBox(height: 10),
              // container with streak message
              Container(
                margin: const EdgeInsets.only(right: 16, top: 8),
                child: Text(
                  dailyStreakString,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              // space between streak message and icon
              SizedBox(height: 20),
              // icon indicating to scroll down
              Center(
                child: Icon(
                  Icons.arrow_drop_down_rounded,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
