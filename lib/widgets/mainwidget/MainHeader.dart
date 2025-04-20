import 'package:flutter/material.dart';
import 'package:reader_app/screens/profile_screen.dart';
import '../../core/constants/constants.dart';

class MainHeader extends StatelessWidget {
  const MainHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topRight,
      child: GestureDetector(
        onTap: () {
          Navigator.push(context,
              MaterialPageRoute(builder: (context) => const ProfileScreen()));
        },
        child: Container(
          decoration: BoxDecoration(
            color: Constants.BookBackgroundColor,
            borderRadius: BorderRadius.circular(14),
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
                  const CircleAvatar(
                    radius: 26,
                    // backgroundImage: TODO: bring user's avatar
                    backgroundColor: Colors.grey,
                  ),
                  Container(
                    margin: const EdgeInsets.only(right: 16, top: 32),
                    child: Text(
                      'أهلاً بعودتك يا تركي', //TODO: bring the name of the user
                      style: TextStyle(
                        color: Constants.mainTextColor,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Container(
                margin: const EdgeInsets.only(right: 16, top: 8),
                child: Text(
                  '12 يوم قراءة متواصلة، استمر ✊', //TODO: extract the streak of the user
                  style: TextStyle(
                    color: Constants.subtitleTextColor,
                    fontSize: 18,
                  ),
                ),
              ),
              SizedBox(height: 20),
              Center(
                child: Icon(
                  Icons.keyboard_double_arrow_down_rounded,
                  color: Constants.mainTextColor,
                  size: 16,
                ),
              )
            ],
          ),
        ),
      ),
    );
    // return Padding(
    //   padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16),
    //   child: Row(
    //     crossAxisAlignment: CrossAxisAlignment.center,
    //     children: [
    //       // ✅ Avatar
    //       const CircleAvatar(
    //         radius: 26,
    //         // backgroundImage: AssetImage('assets/images/avatar.png'), // update this path
    //         backgroundColor: Colors.grey,
    //       ),
    //       const SizedBox(width: 12),

    //       // ✅ Welcome Text
    //       Expanded(
    //         child: Text.rich(
    //           TextSpan(
    //             text: 'أهلاً بعودتك يا ',
    //             style: TextStyle(
    //               color: Constants.mainTextColor,
    //               fontSize: 20,
    //               fontWeight: FontWeight.w600,
    //             ),
    //             children: const [
    //               TextSpan(
    //                 text: 'تركي',
    //                 style: TextStyle(
    //                   color: Color(0xFF5B4DB1),
    //                   fontWeight: FontWeight.bold,
    //                 ),
    //               ),
    //             ],
    //           ),
    //           textAlign: TextAlign.start,
    //         ),
    //       ),
    //     ],
    //   ),
    // );
  }
}
