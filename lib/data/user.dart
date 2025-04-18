class User {
  final String userId;
  final String email;
  String password;
  String name;
  String profilePictureUrl;
  final DateTime createdAt;
  DateTime lastLogin;
  String? lastReadBookId;
  List<String> library;

  User({
    required this.userId,
    required this.email,
    required this.password,
    required this.name,
    required this.profilePictureUrl,
    required this.createdAt,
    required this.lastLogin,
    this.lastReadBookId,
    this.library = const [],
  });
}

final List<User> users = [
  User(
    userId: '1',
    email: 'user1@a.com',
    password: '123',
    name: 'Ahmed',
    profilePictureUrl: 'https://example.com/user1.jpg',
    createdAt: DateTime(2023, 1, 1),
    lastLogin: DateTime(2023, 10, 1),
    lastReadBookId: '2',
    library: ['2', '3'],
  ),
  User(
    userId: '2',
    email: 'user2@a.com',
    password: '123',
    name: 'Ziyad',
    profilePictureUrl: 'https://example.com/user2.jpg',
    createdAt: DateTime(2023, 2, 1),
    lastLogin: DateTime(2023, 10, 2),
    lastReadBookId: '3',
    library: ['1', '3'],
  ),
  User(
    userId: '3',
    email: 'user3@a.com',
    password: '123',
    name: 'Ali',
    profilePictureUrl: 'https://example.com/user3.jpg',
    createdAt: DateTime(2023, 3, 1),
    lastLogin: DateTime(2023, 10, 3),
    lastReadBookId: '1',
    library: ['1', '2'],
  )
];
