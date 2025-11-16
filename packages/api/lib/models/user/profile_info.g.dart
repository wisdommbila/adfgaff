// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_info.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProfileInfo _$ProfileInfoFromJson(Map<String, dynamic> json) => ProfileInfo(
      email: json['email'] as String? ?? '',
      id: (json['id'] as num).toInt(),
      firstName: json['first_name'] as String? ?? '',
      isVerified: json['is_verified'] as bool? ?? false,
      lastName: json['last_name'] as String? ?? '',
      phoneNumber: json['phone_number'] as String? ?? '',
      profilePicture: json['profile_picture'] as String? ?? '',
      username: json['username'] as String? ?? '',
      reactionType: (json['reaction_type'] as num?)?.toInt(),
      hasProfilePic: json['has_profile_pic'] as bool? ?? false,
      hasName: json['has_name'] as bool? ?? false,
      hasDob: json['has_dob'] as bool? ?? false,
    );

Map<String, dynamic> _$ProfileInfoToJson(ProfileInfo instance) =>
    <String, dynamic>{
      'id': instance.id,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'email': instance.email,
      'profile_picture': instance.profilePicture,
      'username': instance.username,
      'phone_number': instance.phoneNumber,
      'is_verified': instance.isVerified,
      'reaction_type': instance.reactionType,
      'has_profile_pic': instance.hasProfilePic,
      'has_name': instance.hasName,
      'has_dob': instance.hasDob,
    };
