import 'package:flutter/material.dart';
import '../../core/constants/constants.dart';

class OnboardingIndicator extends StatelessWidget {
  final int currentIndex;
  final int total;

  const OnboardingIndicator({
    super.key,
    required this.currentIndex,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(
        total,
        (index) => Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: currentIndex == index ? 12 : 8,
          height: currentIndex == index ? 12 : 8,
          decoration: BoxDecoration(
            border: Border.all(color: Constants.primaryButtonColor),
            shape: BoxShape.circle,
            color: currentIndex == index
                ? Constants.primaryButtonColor
                : Colors.white,
          ),
        ),
      ),
    );
  }
}
