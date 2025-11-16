import 'package:json_annotation/json_annotation.dart';

part 'user_profile_media.g.dart';

@JsonSerializable()
class UserProfileMedia {
  final int? id;
  final String? mediaFile;
  final String? mediaType;
  @JsonKey(name: 'uploaded_at')
  final String? uploadedAt;
  final int? profile;

  UserProfileMedia({
    this.id,
    this.mediaFile,
    this.mediaType,
    this.uploadedAt,
    this.profile,
  });

  factory UserProfileMedia.fromJson(Map<String, dynamic> json) =>
      _$UserProfileMediaFromJson(json);

  Map<String, dynamic> toJson() => _$UserProfileMediaToJson(this);
}
