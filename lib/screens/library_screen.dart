import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reader_app/providers/library_provider.dart';
import 'package:reader_app/providers/user_provider.dart';
import 'package:reader_app/screens/library/saved_books_screen.dart';
import 'package:reader_app/screens/library/finished_books_screen.dart';
import '../widgets/library/library_continue_reading_card.dart';

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  @override
  void initState() {
    super.initState();
    // Fetch data when the screen is first loaded
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final user = Provider.of<UserProvider>(context, listen: false).user;
      if (user != null) {
        Provider.of<LibraryProvider>(context, listen: false).fetchData(user.id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final libraryProvider = context.watch<LibraryProvider>();

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: const Text('مكتبتي'),
      ),
      body: libraryProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'أكمل القراءة',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 12),
                  const LibraryContinueReadingCard(),
                  const SizedBox(height: 24),
                  _librarySection(
                    context,
                    icon: Icons.bookmark,
                    iconColor: Colors.blue,
                    title: 'المحفوظات',
                    itemCount: libraryProvider.savedBooks.length,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SavedBooksScreen(),
                        ),
                      );
                    },
                  ),
                  _librarySection(
                    context,
                    icon: Icons.check_circle,
                    iconColor: Colors.green,
                    title: 'مكملة',
                    itemCount: libraryProvider.finishedBooks.length,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const FinishedBooksScreen(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
    );
  }

  // Inline widget for section tiles
  Widget _librarySection(
    BuildContext context, {
    required IconData icon,
    required Color iconColor,
    required String title,
    required int itemCount,
    required VoidCallback onTap,
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: Icon(icon, color: iconColor),
        title: Text(title, style: Theme.of(context).textTheme.bodyMedium),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '$itemCount',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(width: 8),
            const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
          ],
        ),
        onTap: onTap,
      ),
    );
  }
}
