import 'package:api/models/connect/connect_profile.dart';
import 'package:json_annotation/json_annotation.dart';

part 'custom_user.g.dart';

@JsonSerializable()
class CustomUser {
  final int id;
  final String username;
  @JsonKey(name: 'phone_number', defaultValue: '')
  final String? phoneNumber;
  final String email;
  @JsonKey(name: 'is_verified', defaultValue: false)
  final bool isVerified;
  @JsonKey(name: 'first_name', defaultValue: '')
  final String? firstName;
  @JsonKey(name: 'last_name', defaultValue: '')
  final String? lastName;
  final ConnectProfile profile;

  CustomUser({
    required this.id,
    required this.username,
    required this.phoneNumber,
    required this.email,
    required this.isVerified,
    required this.firstName,
    required this.lastName,
    required this.profile,
  });

  factory CustomUser.fromJson(Map<String, dynamic> json) =>
      _$CustomUserFromJson(json);
  Map<String, dynamic> toJson() => _$CustomUserToJson(this);
}
