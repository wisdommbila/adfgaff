// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

User _$UserFromJson(Map<String, dynamic> json) => User(
      id: (json['id'] as num?)?.toInt() ?? 0,
      user: ProfileInfo.fromJson(json['user'] as Map<String, dynamic>?),
      address: getAddressFromJson(json['address'] as Map<String, dynamic>),
      connectProfile: json['connect_profile'] == null
          ? null
          : ConnectProfile.fromJson(
              json['connect_profile'] as Map<String, dynamic>?),
      bio: json['bio'] as String?,
      bioSearchVector: json['bio_search_vector'] as String? ?? '',
      occupation: json['occupation'] as String?,
      dateOfBirth: json['date_of_birth'] as String?,
      phoneNumber: json['phone_number'] as String?,
      gender: json['gender'] as String?,
      religion: json['religion'] as String?,
      coverImage: json['cover_image'] as String?,
      profilePicture: json['profile_picture'] as String?,
      additionalPhotos: (json['additional_photos'] as List<dynamic>?)
              ?.map((e) => AdditionalPhoto.fromJson(e as Map<String, dynamic>?))
              .toList() ??
          [],
      alreadyStick: json['already_stick'] as bool? ?? false,
      alreadySticking: json['already_sticking'] as bool? ?? false,
      isFlagged: json['is_flagged'] as bool? ?? false,
      isVerified: json['is_verified'] as bool? ?? false,
      isBadgeVerified: json['is_badge_verified'] as bool? ?? false,
      lastLogin: json['last_login'] as bool? ?? false,
      updatedAt: json['updated_at'] as String? ?? '',
      createdAt: json['created_at'] as String? ?? '',
      sticker: (json['sticker'] as num?)?.toInt() ?? 0,
      sticking: (json['sticking'] as num?)?.toInt() ?? 0,
      stickers: (json['stickers'] as List<dynamic>?)
              ?.map((e) => ProfileInfo.fromJson(e as Map<String, dynamic>?))
              .toList() ??
          [],
      stickings: (json['stickings'] as List<dynamic>?)
              ?.map((e) => ProfileInfo.fromJson(e as Map<String, dynamic>?))
              .toList() ??
          [],
      distance: (json['distance'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
      'id': instance.id,
      'user': instance.user,
      'address': instance.address,
      'connect_profile': instance.connectProfile,
      'bio': instance.bio,
      'bio_search_vector': instance.bioSearchVector,
      'occupation': instance.occupation,
      'date_of_birth': instance.dateOfBirth,
      'phone_number': instance.phoneNumber,
      'gender': instance.gender,
      'religion': instance.religion,
      'cover_image': instance.coverImage,
      'profile_picture': instance.profilePicture,
      'additional_photos': instance.additionalPhotos,
      'already_stick': instance.alreadyStick,
      'already_sticking': instance.alreadySticking,
      'is_flagged': instance.isFlagged,
      'is_verified': instance.isVerified,
      'is_badge_verified': instance.isBadgeVerified,
      'last_login': instance.lastLogin,
      'updated_at': instance.updatedAt,
      'created_at': instance.createdAt,
      'sticker': instance.sticker,
      'sticking': instance.sticking,
      'stickers': instance.stickers,
      'stickings': instance.stickings,
      'distance': instance.distance,
    };
