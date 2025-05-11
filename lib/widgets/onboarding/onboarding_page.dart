import 'package:flutter/material.dart';
import '../../core/constants/constants.dart';

class OnboardingPage extends StatelessWidget {
  final String title;
  final String subtitle;
  final String? image;

  const OnboardingPage({
    super.key,
    required this.title,
    required this.subtitle,
    this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Spacer(flex: 2),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Constants.mainTextColor, // Primary indigo
            ),
          ),
          const SizedBox(height: 20),
          Card(
            elevation: 0,
            color: const Color(0xFFFAF9F6),
            child: Padding(
              padding:
                  const EdgeInsets.all(16.0), // Added padding inside the card
              child: Column(
                mainAxisSize: MainAxisSize.min, // Avoid unnecessary space
                children: [
                  Text(
                    subtitle,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      color: Constants
                          .subtitleTextColor, // Comfortable reading dark gray
                    ),
                  ),
                  const SizedBox(height: 10), // Add spacing before the image
                  if (image != null && image!.isNotEmpty)
                    Image.asset(
                      image!,
                      fit: BoxFit.cover, // Adjust image fit
                    ),
                ],
              ),
            ),
          ),
          const Spacer(flex: 3),
        ],
      ),
    );
  }
}
