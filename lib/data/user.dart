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

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      userId: json['userId'],
      email: json['email'],
      password: json['password'],
      name: json['name'],
      profilePictureUrl: json['profilePictureUrl'],
      createdAt: DateTime.parse(json['createdAt']),
      lastLogin: DateTime.parse(json['lastLogin']),
      lastReadBookId: json['lastReadBookId'],
      library: List<String>.from(json['library']),
    );
  }
}
