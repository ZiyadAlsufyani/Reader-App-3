// MainHeader.dart
import 'package:flutter/material.dart';
import '../../core/constants/constants.dart';

class MainHeader extends StatelessWidget {
  const MainHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topRight,
      child: Container(
        margin: const EdgeInsets.only(top: 24, bottom: 24, right: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: const EdgeInsets.only(right: 16, top: 32),
              child: Text(
                'أهلاً بعودتك ياbbb تركي',
                style: TextStyle(
                  color: Constants.mainTextColor,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Container(
              margin: const EdgeInsets.only(right: 16, top: 8),
              child: Text(
                '12 يوم قراءة متواصلة، استمر ✊',
                style: TextStyle(
                  color: Constants.subtitleTextColor,
                  fontSize: 20,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
