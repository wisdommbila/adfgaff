class User {
  final int id;
  final String username;
  final String fullName;
  final String avatar;

  User({
    required this.id,
    required this.username,
    required this.fullName,
    required this.avatar,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      username: json['username'],
      fullName: json['full_name'],
      avatar: json['avatar'],
    );
  }
}
