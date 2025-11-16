class UserMode {
  int id;
  String? firstName;
  String? lastName;
  String? email;
  String? profilePicture;
  String? username;
  String? phoneNumber;
  bool isVerified;
  String? reactionType;

  UserMode({
    required this.id,
    this.firstName,
    this.lastName,
    this.email,
    this.profilePicture,
    this.username,
    this.phoneNumber,
    required this.isVerified,
    this.reactionType,
  });

  factory UserMode.fromJson(Map<String, dynamic> json) {
    return UserMode(
      id: json['id'],
      firstName: json['first_name'] ?? '',
      lastName: json['last_name'] ?? '',
      email: json['email'] ?? '',
      profilePicture: json['profile_picture'] ?? '',
      username: json['username'] ?? '',
      phoneNumber: json['phone_number'] ?? '',
      isVerified: json['is_verified'] ?? false,
      reactionType: json['reaction_type'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'first_name': firstName,
      'last_name': lastName,
      'email': email,
      'profile_picture': profilePicture,
      'username': username,
      'phone_number': phoneNumber,
      'is_verified': isVerified,
      'reaction_type': reactionType,
    };
  }
}
