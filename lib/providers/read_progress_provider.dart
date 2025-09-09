import 'package:flutter/material.dart';

class ReadProgressProvider extends ChangeNotifier {
  int _currentPage = 0;
  int totalPages = 1;

  int get currentPage => _currentPage;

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
    // saveProgress();
    notifyListeners();
  }

  void setTotalPages(int count) {
    totalPages = count;
    notifyListeners();
  }

  // void removeProgress() {
  //   _currentPage = 0;
  // }
}
