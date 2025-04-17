import 'package:flutter/foundation.dart';
import '../data/user.dart';

class UserProvider with ChangeNotifier {
  late User _user;

  User get user => _user;

  void setUser(User newUser) {
    _user = newUser;
    notifyListeners();
  }

  void updateLastReadBook(String bookId) {
    _user.lastReadBookId = bookId;
    notifyListeners();
  }

  void updateLastLogin(DateTime dateTime) {
    _user.lastLogin = dateTime;
    notifyListeners();
  }

  void updateName(String name) {
    _user.name = name;
    notifyListeners();
  }

  void updateProfilePicture(String url) {
    _user.profilePictureUrl = url;
    notifyListeners();
  }

  void addToLibrary(String bookId) {
    if (!_user.library.contains(bookId)) {
      _user.library.add(bookId);
      notifyListeners();
    }
  }

  void removeFromLibrary(String bookId) {
    if (_user.library.contains(bookId)) {
      _user.library.remove(bookId);
      notifyListeners();
    }
  }
}
