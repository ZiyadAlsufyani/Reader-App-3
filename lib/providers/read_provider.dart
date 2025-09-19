import 'package:flutter/material.dart';
import 'package:reader_app/models/Read.dart';

class ReadProvider with ChangeNotifier {
  Read? _read;
  Read? get read => _read;

  // Methods for read
  void setRead(Read read) {
    _read = read;
    notifyListeners();
  }

  void clearRead() {
    _read = null;
    notifyListeners();
  }
}
