import 'package:flutter/foundation.dart';

class UserProvider with ChangeNotifier {
  final String _userId;
  final String _email;
  String _password;
  String _name;
  String _profilePictureUrl;
  final DateTime _createdAt;
  DateTime _lastLogin;
  String? _lastReadBookId;
  List<String> _library;

  UserProvider({
    required String userId,
    required String email,
    required password,
    required String name,
    required String profilePictureUrl,
    required DateTime createdAt,
    required DateTime lastLogin,
    String? lastReadBookId,
    List<String> library = const [],
  })  : _userId = userId,
        _email = email,
        _password = password,
        _name = name,
        _profilePictureUrl = profilePictureUrl,
        _createdAt = createdAt,
        _lastLogin = lastLogin,
        _lastReadBookId = lastReadBookId,
        _library = library;

  String get userId => _userId;
  String get email => _email;
  String get password => _password;
  String get name => _name;
  String get profilePictureUrl => _profilePictureUrl;
  DateTime get createdAt => _createdAt;
  DateTime get lastLogin => _lastLogin;
  String? get lastReadBookId => _lastReadBookId;
  List<String> get library => _library;

  // Update methods
  void updateLastReadBook(String bookId) {
    _lastReadBookId = bookId;
    notifyListeners();
  }

  void updateLastLogin(DateTime dateTime) {
    _lastLogin = dateTime;
    notifyListeners();
  }

  void updateName(String name) {
    _name = name;
    notifyListeners();
  }

  void updateProfilePicture(String url) {
    _profilePictureUrl = url;
    notifyListeners();
  }

  //Library methods
  void addToLibrary(String bookId) {
    if (!_library.contains(bookId)) {
      _library.add(bookId);
      notifyListeners();
    }
  }

  void removeFromLibrary(String bookId) {
    if (_library.contains(bookId)) {
      _library.remove(bookId);
      notifyListeners();
    }
  }
}
