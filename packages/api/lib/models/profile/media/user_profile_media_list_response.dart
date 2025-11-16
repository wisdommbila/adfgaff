import 'package:json_annotation/json_annotation.dart';
import 'user_profile_media.dart';

part 'user_profile_media_list_response.g.dart';

@JsonSerializable()
class UserProfileMediaListResponse {
  final String message;
  final bool status;
  final List<UserProfileMedia> data;

  UserProfileMediaListResponse({
    required this.message,
    required this.status,
    required this.data,
  });

  factory UserProfileMediaListResponse.fromJson(Map<String, dynamic> json) =>
      _$UserProfileMediaListResponseFromJson(json);

  Map<String, dynamic> toJson() => _$UserProfileMediaListResponseToJson(this);
}
