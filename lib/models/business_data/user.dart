import 'dart:convert';

import 'package:collection/collection.dart';

class User {
  final String? email;
  final String? username;

  const User({this.email, this.username});

  @override
  String toString() => 'User(email: $email, username: $username)';

  factory User.fromMap(Map<String, dynamic> data) => User(
        email: data['email'] as String?,
        username: data['username'] as String?,
      );

  Map<String, dynamic> toMap() => {
        'email': email,
        'username': username,
      };

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [User].
  factory User.fromJson(String data) {
    return User.fromMap(json.decode(data) as Map<String, dynamic>);
  }

  /// `dart:convert`
  ///
  /// Converts [User] to a JSON string.
  String toJson() => json.encode(toMap());

  User copyWith({
    String? email,
    String? username,
  }) {
    return User(
      email: email ?? this.email,
      username: username ?? this.username,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    if (other is! User) return false;
    final mapEquals = const DeepCollectionEquality().equals;
    return mapEquals(other.toMap(), toMap());
  }

  @override
  int get hashCode => email.hashCode ^ username.hashCode;
}
