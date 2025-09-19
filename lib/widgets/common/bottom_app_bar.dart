import 'package:flutter/material.dart';

class CustomBottomAppBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onTabSelected;

  const CustomBottomAppBar({
    super.key,
    required this.selectedIndex,
    required this.onTabSelected,
  });

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      child: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(
              color: Theme.of(context).dividerColor,
              width: 0.5,
            ),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _iconButton(context, Icons.home_outlined, 0, 'الرئيسية'),
            _iconButton(context, Icons.book_outlined, 1, 'مكتبتي'),
            _iconButton(context, Icons.explore_outlined, 2, 'إستكشاف'),
            _iconButton(context, Icons.person_outlined, 3, 'الملف الشخصي'),
          ],
        ),
      ),
    );
  }

  Widget _iconButton(
      BuildContext context, IconData icon, int index, String label) {
    return Expanded(
      child: InkWell(
        onTap: () => (index != selectedIndex) ? onTabSelected(index) : null,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 36,
              shadows: [
                Shadow(
                  color: const Color.fromARGB(50, 0, 0, 0),
                  offset: Offset(0, 2),
                  blurRadius: 8,
                )
              ],
              color: selectedIndex == index
                  ? Theme.of(context).iconTheme.color
                  : Theme.of(context).textTheme.bodyMedium?.color,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                color: selectedIndex == index
                    ? Theme.of(context).iconTheme.color
                    : Theme.of(context).textTheme.bodyMedium?.color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// bottom app bar widget, which is used in the main screen and library screen and
// (later Explore page), it has 3 buttons, home, library and explore
// when the user clicks on any of the buttons, it navigates to the corresponding screen
// when user clicks on the current screen button, it does nothing

// class CustomBottomAppBar extends StatelessWidget {
//   final int selectedIndex;

//   const CustomBottomAppBar({
//     super.key,
//     required this.selectedIndex,
//   });

//   void _navigate(BuildContext context, int index) {
//     Widget target;
//     switch (index) {
//       case 0:
//         target = const MainScreen();
//         Navigator.pushAndRemoveUntil(
//           context,
//           MaterialPageRoute(builder: (_) => target),
//           (route) => false,
//         );
//         break;
//       case 1:
//         target = const LibraryScreen();
//         Navigator.pushAndRemoveUntil(
//           context,
//           MaterialPageRoute(builder: (_) => target),
//           (route) => false,
//         );
//         break;

//       // case 2:
//       //   target = const ExplorePage();
//       //   break;

//       case 3:
//         target = const ProfileScreen();
//         Navigator.pushAndRemoveUntil(
//           context,
//           MaterialPageRoute(builder: (_) => target),
//           (route) => false,
//         );
//         break;

//       default:
//         return;
//     }
//     // Navigator.pushReplacement(
//     //   context,
//     //   MaterialPageRoute(builder: (_) => target),
//     // );
//   }

//   // Helper method to build the bottom app bar,
//   // then call the _iconButton to create each button
//   @override
//   Widget build(BuildContext context) {
//     return BottomAppBar(
//       child: Container(
//         decoration: BoxDecoration(
//           border: Border(
//             top: BorderSide(
//               color: Theme.of(context).dividerColor,
//               width: 0.5,
//             ),
//           ),
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//           children: [
//             _iconButton(context, Icons.account_circle, 3),
//             _iconButton(context, Icons.home, 0),
//             _iconButton(context, Icons.book, 1),
//             _iconButton(context, Icons.explore, 2),
//           ],
//         ),
//       ),
//     );
//   }

//   // Helper method to create an icon button for the bottom app bar
//   Widget _iconButton(context, IconData icon, int caseNumber) {
//     return Expanded(
//         child: InkWell(
//             onTap: () => (caseNumber != selectedIndex)
//                 ? _navigate(context, caseNumber)
//                 : null,
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 // Add a shadow to the icon to make it look like a button
//                 Icon(
//                   icon,
//                   size: 36,
//                   shadows: <Shadow>[
//                     Shadow(
//                         color: const Color.fromARGB(50, 0, 0, 0),
//                         offset: const Offset(0, 2),
//                         blurRadius: 8)
//                   ],
//                   color: selectedIndex == caseNumber
//                       ? Theme.of(context).iconTheme.color
//                       : Colors.grey[600],
//                 )
//               ],
//             )));
//   }
// }
