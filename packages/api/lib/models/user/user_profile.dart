// ============================================
// FILE: user_profile.dart
// ============================================
import 'package:api/models/user/user.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_profile.g.dart';

@JsonSerializable()
class UserProfile {
  final String? message;
  final bool? status;
  final User data;

  const UserProfile({
    required this.message,
    required this.data,
    required this.status,
  });

  factory UserProfile.fromJson(Map<String, dynamic>? json) =>
      _$UserProfileFromJson(json ?? {});
  Map<String, dynamic> toJson() => _$UserProfileToJson(this);
}