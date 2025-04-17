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
    lastReadBookId: 'book1',
    library: ['book1', 'book2'],
  ),
  User(
    userId: '2',
    email: 'user2@a.com',
    password: '1233',
    name: 'Ziyad',
    profilePictureUrl: 'https://example.com/user2.jpg',
    createdAt: DateTime(2023, 2, 1),
    lastLogin: DateTime(2023, 10, 2),
    lastReadBookId: 'book3',
    library: ['book3', 'book4'],
  ),
  User(
    userId: '3',
    email: 'user3@a.com',
    password: '12333',
    name: 'Ali',
    profilePictureUrl: 'https://example.com/user3.jpg',
    createdAt: DateTime(2023, 3, 1),
    lastLogin: DateTime(2023, 10, 3),
    lastReadBookId: 'book5',
    library: ['book5', 'book6'],
  )
];
