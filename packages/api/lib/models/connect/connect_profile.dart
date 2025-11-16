import 'package:json_annotation/json_annotation.dart';

part 'connect_profile.g.dart';

@JsonSerializable()
class ConnectProfile {
  @JsonKey(name: 'profile_picture')
  final String? profilePicture;
  @JsonKey(name: 'cover_image')
  final String? coverImage;
  @JsonKey(name: 'profile_image', defaultValue: '')
  final String profileImage;
  @JsonKey(name: 'bio', defaultValue: '')
  final String bio;
  @JsonKey(name: 'already_stick', defaultValue: false)
  final bool alreadyStick;
  @JsonKey(name: 'already_sticking', defaultValue: false)
  final bool alreadySticking;

  ConnectProfile({
    this.profilePicture,
    this.coverImage,
    required this.profileImage,
    required this.bio,
    required this.alreadyStick,
    required this.alreadySticking,
  });

  factory ConnectProfile.fromJson(Map<String, dynamic> json) =>
      _$ConnectProfileFromJson(json);
  Map<String, dynamic> toJson() => _$ConnectProfileToJson(this);
}
