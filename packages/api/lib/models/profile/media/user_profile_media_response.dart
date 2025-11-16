// user_profile_media_response.dart
import 'package:json_annotation/json_annotation.dart';
import 'user_profile_media.dart';

part 'user_profile_media_response.g.dart';

@JsonSerializable()
class UserProfileMediaResponse {
  final String message;
  final bool status;
  final UserProfileMedia data;

  UserProfileMediaResponse({
    required this.message,
    required this.status,
    required this.data,
  });

  factory UserProfileMediaResponse.fromJson(Map<String, dynamic> json) =>
      _$UserProfileMediaResponseFromJson(json);

  Map<String, dynamic> toJson() => _$UserProfileMediaResponseToJson(this);
}
