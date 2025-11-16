import 'package:api/api.dart';
import 'package:json_annotation/json_annotation.dart';

part 'authenticated_user.g.dart';

@JsonSerializable()
class AuthenticatedUser {
  final ProfileInfo user;
  @JsonKey(defaultValue: '')
  final String token;

  const AuthenticatedUser({
    required this.token,
    required this.user,
  });

  factory AuthenticatedUser.fromJson(Map<String, dynamic>? json) =>
      _$AuthenticatedUserFromJson(json ?? {});
  Map<String, dynamic> toJson() => _$AuthenticatedUserToJson(this);

  static idFromJson(Map<String, dynamic> data) {
    return data['id'];
  }

  static usernameFromJson(Map<String, dynamic> data) {
    return data['username'];
  }

  static emailFromJson(Map<String, dynamic> data) {
    return data['email'];
  }

  static isVerifiedFromJson(Map<String, dynamic> data) {
    return data['is_verified'];
  }

  static phoneFromJson(Map<String, dynamic> data) {
    return data['phone_number'];
  }
}
