// ============================================
// FILE: user.dart
// ============================================
import 'package:api/models/user/connect_profile.dart';
import 'package:api/models/user/user_address.dart';
import 'package:json_annotation/json_annotation.dart';

import '../home/post/feed_model.dart';
import 'additional_photo.dart';
import 'profile_info.dart';

part 'user.g.dart';

@JsonSerializable()
class User {
  @JsonKey(defaultValue: 0)
  final int id;
  final ProfileInfo user;
  @JsonKey(fromJson: getAddressFromJson)
  final UserAddress? address;
  // @JsonKey(name: 'location')
  // final Location? location;
  @JsonKey(name: 'connect_profile')
  final ConnectProfile? connectProfile;
  final String? bio;
  @JsonKey(name: 'bio_search_vector', defaultValue: '')
  final String? bioSearchVector;
  final String? occupation;
  @JsonKey(name: 'date_of_birth')
  final String? dateOfBirth;
  @JsonKey(name: 'phone_number')
  final String? phoneNumber;
  final String? gender;
  final String? religion;
  @JsonKey(name: 'cover_image')
  final String? coverImage;
  @JsonKey(name: 'profile_picture')
  final String? profilePicture;
  @JsonKey(name: 'additional_photos', defaultValue: [])
  final List<AdditionalPhoto>? additionalPhotos;
  @JsonKey(name: 'already_stick', defaultValue: false)
  final bool alreadyStick;
  @JsonKey(name: 'already_sticking', defaultValue: false)
  final bool alreadySticking;
  @JsonKey(name: 'is_flagged', defaultValue: false)
  final bool isFlagged;
  @JsonKey(name: 'is_verified', defaultValue: false)
  final bool isVerified;
  @JsonKey(name: 'is_badge_verified', defaultValue: false)
  final bool isBadgeVerified;
  @JsonKey(name: 'last_login', defaultValue: false)
  final bool lastLogin;
  @JsonKey(name: 'updated_at', defaultValue: '')
  final String? updatedAt;
  @JsonKey(name: 'created_at', defaultValue: '')
  final String? createdAt;
  @JsonKey(defaultValue: 0)
  final int? sticker;
  @JsonKey(defaultValue: 0)
  final int? sticking;
  @JsonKey(defaultValue: [])
  final List<ProfileInfo>? stickers;
  @JsonKey(defaultValue: [])
  final List<ProfileInfo>? stickings;
  final double? distance;

  const User({
    required this.id,
    required this.user,
    this.address,
    // this.location,
    this.connectProfile,
    this.bio,
    this.bioSearchVector,
    this.occupation,
    this.dateOfBirth,
    this.phoneNumber,
    this.gender,
    this.religion,
    this.coverImage,
    this.profilePicture,
    this.additionalPhotos,
    required this.alreadyStick,
    required this.alreadySticking,
    required this.isFlagged,
    required this.isVerified,
    required this.isBadgeVerified,
    required this.lastLogin,
    this.updatedAt,
    this.createdAt,
    this.sticker,
    this.sticking,
    this.stickers,
    this.stickings,
    this.distance,
  });

  factory User.fromJson(Map<String, dynamic>? json) =>
      _$UserFromJson(json ?? {});
  Map<String, dynamic> toJson() => _$UserToJson(this);
}