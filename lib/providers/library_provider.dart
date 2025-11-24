import 'package:flutter/material.dart';
import 'package:amplify_flutter/amplify_flutter.dart';
import '../models/ModelProvider.dart';
import '../Network/API/api_service.dart';

class LibraryProvider with ChangeNotifier {
  List<UserBookProgress> _savedBooks = [];
  List<UserBookProgress> _finishedBooks = [];
  bool _isLoading = false;

  List<UserBookProgress> get savedBooks => _savedBooks;
  List<UserBookProgress> get finishedBooks => _finishedBooks;
  bool get isLoading => _isLoading;

  Future<void> fetchData(String userId) async {
    _isLoading = true;
    notifyListeners();

    try {
      // Fetch all progress entries for the user
      final allProgress = await ApiService.listProgressByUser(userId);

      // Filter for saved books
      _savedBooks = allProgress
          .where((p) => p != null && p.isSaved == true)
          .cast<UserBookProgress>()
          .toList();

      // Filter for finished books
      _finishedBooks = allProgress
          .where((p) => p != null && p.isFinished == true)
          .cast<UserBookProgress>()
          .toList();
    } catch (e) {
      safePrint('Error fetching library data: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
