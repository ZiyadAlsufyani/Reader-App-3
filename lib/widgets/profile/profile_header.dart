// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:reader_app/providers/user_provider.dart';

// class ProfileHeader extends StatefulWidget {
//   const ProfileHeader({super.key});

//   @override
//   State<ProfileHeader> createState() => _ProfileHeaderState();
// }

// class _ProfileHeaderState extends State<ProfileHeader> {
//   bool isEditing = false;
//   String? name;
//   String? email;
//   final TextEditingController _controller = TextEditingController();

//   @override
//   void didChangeDependencies() {
//     super.didChangeDependencies();

//     final user = Provider.of<UserProvider>(context).user;
//     if (user != null) {
//       name = user.givenName;
//       email = user.email;
//       _controller.text = name!;
//     }
//   }

//   void _toggleEdit() {
//     setState(() {
//       isEditing = !isEditing;
//     });
//   }

//   void _saveName() {
//     setState(() {
//       name = _controller.text;
//       isEditing = false;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         isEditing
//             ? TextField(
//                 controller: _controller,
//                 decoration: InputDecoration(
//                   labelText: 'الأسم',
//                   suffixIcon: IconButton(
//                     icon: const Icon(Icons.check),
//                     onPressed: _saveName,
//                   ),
//                 ),
//               )
//             : Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(name ?? 'لا يوجد اسم',
//                       style: Theme.of(context).textTheme.bodyMedium),
//                   IconButton(
//                     icon: const Icon(Icons.edit),
//                     onPressed: _toggleEdit,
//                   )
//                 ],
//               ),
//         const SizedBox(height: 4),
//         Text(
//           email != null ? '@${email!.split('@')[0]}' : '@مستخدم',
//         ),
//         const SizedBox(height: 8),
//         Text(email ?? 'لا يوجد بريد إلكتروني',
//             style: Theme.of(context).textTheme.bodyMedium),
//       ],
//     );
//   }
// }
