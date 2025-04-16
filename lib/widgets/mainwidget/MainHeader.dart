import 'package:flutter/material.dart';
import '../../core/constants/constants.dart';

class MainHeader extends StatelessWidget {
  const MainHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // ✅ Avatar
          const CircleAvatar(
            radius: 26,
            // backgroundImage: AssetImage('assets/images/avatar.png'), // update this path
            backgroundColor: Colors.grey,
          ),
          const SizedBox(width: 12),

          // ✅ Welcome Text
          Expanded(
            child: Text.rich(
              TextSpan(
                text: 'أهلاً بعودتك يا ',
                style: TextStyle(
                  color: Constants.mainTextColor,
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
                children: const [
                  TextSpan(
                    text: 'تركي',
                    style: TextStyle(
                      color: Color(0xFF5B4DB1),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              textAlign: TextAlign.start,
            ),
          ),
        ],
      ),
    );
  }
}
