import 'package:flutter/material.dart';
import 'package:reader_app/data/Book.dart';

class BookProvider with ChangeNotifier {
  Book? _book;

  Book? get book => _book;

  void setBook(Book book) {
    _book = book;
    notifyListeners();
  }

  void clearBook() {
    _book = null;
    notifyListeners();
  }
}
