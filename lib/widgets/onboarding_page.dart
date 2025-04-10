import 'package:flutter/material.dart';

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
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFFFFFFFf), // Primary indigo
            ),
          ),
          const SizedBox(height: 20),
          Card(
<<<<<<< HEAD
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
                    style: const TextStyle(
                      fontSize: 18,
                      color: Color(0xFF333333), // Comfortable reading dark gray
                    ),
                  ),
                  const SizedBox(height: 10), // Add spacing before the image
                  if (image != null && image!.isNotEmpty)
                    Image.asset(
                      image!,
                      fit: BoxFit.cover, // Adjust image fit
                    ),
                ],
=======
            elevation: 23.4,
            color: Color(0xFFe0ddcf),
            child: Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 18,
                color: Color(0xFF333333), // Comfortable reading dark gray
>>>>>>> 7bc58c3 (some pages added)
              ),
            ),
          ),
          const Spacer(flex: 3),
        ],
      ),
    );
  }
}
