// user_register_only.dart
import 'package:json_annotation/json_annotation.dart';

part 'user_register_only.g.dart'; // Generated file

@JsonSerializable()
class UserRegisterOnly {
  @JsonKey(name: 'email')
  final String? email;
  final String? username;
  final String? password;

  UserRegisterOnly({
    this.email,
    this.username,
    this.password,
  });

  factory UserRegisterOnly.fromJson(Map<String, dynamic> json) =>
      _$UserRegisterOnlyFromJson(json);

  Map<String, dynamic> toJson() => _$UserRegisterOnlyToJson(this);
}
