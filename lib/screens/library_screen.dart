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
        title: const Text('My Library'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
              backgroundColor: Colors.purple.shade300,
              child: const Text('P', style: TextStyle(color: Colors.white)),
            ),
          )
        ],
      ),
      body: libraryProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Continue Reading',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  const LibraryContinueReadingCard(),
                  const SizedBox(height: 24),
                  _LibrarySectionTile(
                    icon: Icons.bookmark,
                    iconColor: Colors.blue,
                    title: 'Saved',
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
                  _LibrarySectionTile(
                    icon: Icons.collections,
                    iconColor: Colors.purple,
                    title: 'Collections',
                    itemCount: 0, // Placeholder
                    onTap: () { /* TODO: Navigate to collections screen */ },
                  ),
                   _LibrarySectionTile(
                    icon: Icons.check_circle,
                    iconColor: Colors.green,
                    title: 'Finished',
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
                  _LibrarySectionTile(
                    icon: Icons.download_done,
                    iconColor: Colors.orange,
                    title: 'Downloads',
                    itemCount: 0, // We will implement this logic later
                    onTap: () { /* TODO: Navigate to downloads list screen */ },
                  ),
                ],
              ),
            ),
    );
  }
}

// Reusable tile for the library sections
class _LibrarySectionTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final int itemCount;
  final VoidCallback onTap;

  const _LibrarySectionTile({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.itemCount,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(icon, color: iconColor),
        title: Text(title),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('items $itemCount', style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(width: 8),
            const Icon(Icons.arrow_forward_ios, size: 16),
          ],
        ),
        onTap: onTap,
      ),
    );
  }
}