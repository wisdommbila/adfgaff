// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'connect_profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ConnectProfile _$ConnectProfileFromJson(Map<String, dynamic> json) =>
    ConnectProfile(
      profilePicture: json['profile_picture'] as String?,
      coverImage: json['cover_image'] as String?,
      profileImage: json['profile_image'] as String? ?? '',
      bio: json['bio'] as String? ?? '',
      alreadyStick: json['already_stick'] as bool? ?? false,
      alreadySticking: json['already_sticking'] as bool? ?? false,
    );

Map<String, dynamic> _$ConnectProfileToJson(ConnectProfile instance) =>
    <String, dynamic>{
      'profile_picture': instance.profilePicture,
      'cover_image': instance.coverImage,
      'profile_image': instance.profileImage,
      'bio': instance.bio,
      'already_stick': instance.alreadyStick,
      'already_sticking': instance.alreadySticking,
    };
