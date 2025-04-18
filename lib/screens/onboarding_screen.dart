import 'package:flutter/material.dart';
import 'package:reader_app/screens/signup_screen.dart';
import 'package:reader_app/widgets/onboarding/onboarding_indicator.dart';
import '../core/constants/constants.dart';
import '../data/onboarding_data.dart';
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
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Constants
                          .primaryButtonColor, // Background color of the button
                    ),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const SignUpScreen()),
                      );
                    },
                    child: const Text(
                      'تخطي',
                      style: TextStyle(
                        fontSize: 16,
                        color: Color(0xffffffff),
                      ),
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
                    backgroundColor: Constants
                        .primaryButtonColor, // Background color of the button
                  ),
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const SignUpScreen()),
                    );
                  },
                  child: const Text(
                    'ابدأ الآن',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xfffffffff),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
