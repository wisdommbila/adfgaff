class Contact {
  final int id;
  String? firstName;
  String? lastName;
  String username;
  String email;
  bool isVerified = false;

  Contact({
    required this.id,
    this.firstName,
    this.lastName,
    required this.username,
    required this.email,
    required this.isVerified,
  });

  factory Contact.fromMap(Map<String, dynamic> data) => Contact(
        id: data['id'],
        firstName: data['first_name'],
        lastName: data['last_name'],
        username: data['username'],
        email: data['email'],
        isVerified: data['is_verified'],
      );

  Map<String, dynamic> toMap() => {
        "id": id,
        "first_name": firstName,
        "last_name": lastName,
        "username": username,
        "email": email,
        "is_verified": isVerified,
      };
}
