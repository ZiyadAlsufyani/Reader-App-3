import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reader_app/providers/user_provider.dart';

class ProfileInfoCard extends StatefulWidget {
  const ProfileInfoCard({super.key});

  @override
  State<ProfileInfoCard> createState() => _ProfileInfoCardState();
}

class _ProfileInfoCardState extends State<ProfileInfoCard> {
  late String _createdDate;

  @override
  void initState() {
    super.initState();
    // Access the UserProvider to get the initial user data.
    // context.read is used here because initState is called before the first build,
    // and we only need to read the value once.
    final user = context.read<UserProvider>().user;
    if (user?.createdAt != null) {
      final DateTime date = user!.createdAt!.getDateTimeInUtc().toLocal();
      _createdDate = "${date.day}/${date.month}/${date.year}";
    } else {
      _createdDate = 'تاريخ غير معروف'; // Default value if createdAt is null
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().user;
    final name = user?.givenName ?? 'مستخدم';

    return Center(
      child: SizedBox(
        width: double.infinity,
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 48,
                  backgroundColor: Theme.of(context).primaryColor.withAlpha(38),
                  child: Icon(
                    Icons.person,
                    size: 48,
                    color: Theme.of(context).primaryColor,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  name,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 6),
                Text(
                  'قارئ مميز منذ $_createdDate',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                //// THERE ARE NO USERSTATICS IN DATABASE SCHEMA YET
                // const SizedBox(height: 16),
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                //   children: const [
                //     _Stat(number: '24', label: 'متابع'),
                //     _Stat(number: '8', label: 'مراجعة'),
                //     _Stat(number: '142', label: 'كتاب مقروء'),
                //   ],
                // )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// class _Stat extends StatelessWidget {
//   final String number;
//   final String label;
//   const _Stat({required this.number, required this.label});

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Text(
//           number,
//           style: Theme.of(context)
//               .textTheme
//               .titleMedium
//               ?.copyWith(fontWeight: FontWeight.w700),
//         ),
//         const SizedBox(height: 4),
//         Text(
//           label,
//           style: Theme.of(context).textTheme.bodySmall,
//         )
//       ],
//     );
//   }
// }
