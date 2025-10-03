import 'package:flutter/material.dart';
import 'package:reader_app/services/analytics_service.dart';

class ReadProgressProvider extends ChangeNotifier {
  int _currentPage = 0;
  int totalPages = 1;
  String? _currentBookId;
  String? _currentBookTitle;
  bool _hasCompleted = false;

  int get currentPage => _currentPage;
  double get progressPercentage => totalPages > 0 ? (_currentPage + 1) / totalPages : 0;
  bool get isCompleted => _currentPage >= totalPages - 1;

  Future<void> loadProgress() async {
    // // Simulate loading progress (later replace with real API)
    // await Future.delayed(
    //     const Duration(milliseconds: 500)); // simulate network delay
    _currentPage = 0; // start from page 0
    notifyListeners();
  }

  Future<void> saveProgress() async {
    // Simulate saving progress (later replace with real API)
    await Future.delayed(
        const Duration(milliseconds: 300)); // simulate save delay
    // No real saving yet
  }

  void updatePage(int page) {
    _currentPage = page;
    
    // Check if book is completed and track it
    if (!_hasCompleted && isCompleted && _currentBookId != null && _currentBookTitle != null) {
      _hasCompleted = true;
      // Calculate total reading time (simplified - in a real app you'd track this more precisely)
      final totalReadingTime = (totalPages * 30); // Assume 30 seconds per page average
      AnalyticsService().trackBookCompleted(_currentBookId!, _currentBookTitle!, totalReadingTime);
    }
    
    // saveProgress();
    notifyListeners();
  }

  void setTotalPages(int count) {
    totalPages = count;
    notifyListeners();
  }

  void setCurrentBook(String bookId, String bookTitle) {
    _currentBookId = bookId;
    _currentBookTitle = bookTitle;
    _hasCompleted = false;
    notifyListeners();
  }

  // void removeProgress() {
  //   _currentPage = 0;
  // }
}
