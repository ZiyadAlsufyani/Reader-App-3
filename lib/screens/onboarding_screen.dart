import 'package:flutter/material.dart';
import 'package:reader_app/providers/shared_preferences.dart';
import 'package:reader_app/screens/signup_screen.dart';
import 'package:reader_app/widgets/onboarding/onboarding_indicator.dart';
import '../widgets/onboarding/onboarding_text.dart';
import '../widgets/onboarding/onboarding_page.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();

  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            controller: _controller,
            itemCount: onboardingPages.length,
            onPageChanged: (index) {
              setState(() => _currentPage = index);
            },
            itemBuilder: (context, index) {
              return OnboardingPage(
                title: onboardingPages[index]['title']!,
                subtitle: onboardingPages[index]['subtitle']!,
                image: onboardingPages[index]['image'],
              );
            },
          ),
          if (_currentPage != onboardingPages.length - 1)
            Positioned(
              bottom: 30,
              left: 20,
              right: 20,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  OnboardingIndicator(
                    currentIndex: _currentPage,
                    total: onboardingPages.length,
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const SignUpScreen()),
                      );
                      SharedPref.setOnboardingCompleted(true);
                    },
                    child: Text(
                      'تخطي',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
            ),
          if (_currentPage == onboardingPages.length - 1)
            Positioned(
              bottom: 30,
              left: 0,
              right: 0,
              child: Center(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(horizontal: 80, vertical: 20),
                  ),
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const SignUpScreen()),
                    );
                    SharedPref.setOnboardingCompleted(true);
                  },
                  child: const Text(
                    'ابدأ الآن',
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
