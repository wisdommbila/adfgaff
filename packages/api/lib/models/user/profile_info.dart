import 'package:json_annotation/json_annotation.dart';

part 'profile_info.g.dart';

@JsonSerializable()
class ProfileInfo {
  final int id;

  @JsonKey(name: 'first_name', defaultValue: '')
  final String firstName;

  @JsonKey(name: 'last_name', defaultValue: '')
  final String lastName;

  @JsonKey(defaultValue: '')
  final String email;

  @JsonKey(defaultValue: '', name: 'profile_picture')
  final String? profilePicture;

  @JsonKey(defaultValue: '')
  final String? username;

  @JsonKey(name: 'phone_number', defaultValue: '')
  final String phoneNumber;

  @JsonKey(name: 'is_verified', defaultValue: false)
  final bool isVerified;

  @JsonKey(name: 'reaction_type')
  int? reactionType;

  @JsonKey(name: 'has_profile_pic', defaultValue: false)
  final bool? hasProfilePic;

  @JsonKey(name: 'has_name', defaultValue: false)
  final bool? hasName;

  @JsonKey(name: 'has_dob', defaultValue: false)
  final bool? hasDob;

  ProfileInfo({
    required this.email,
    required this.id,
    required this.firstName,
    required this.isVerified,
    required this.lastName,
    required this.phoneNumber,
    this.profilePicture,
    this.username,
    this.reactionType,
    this.hasProfilePic,
    this.hasName,
    this.hasDob,
  });

  factory ProfileInfo.fromJson(Map<String, dynamic>? json) =>
      _$ProfileInfoFromJson(json ?? {});

  Map<String, dynamic> toJson() => _$ProfileInfoToJson(this);
}
