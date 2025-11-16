// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile_media.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserProfileMedia _$UserProfileMediaFromJson(Map<String, dynamic> json) =>
    UserProfileMedia(
      id: (json['id'] as num?)?.toInt(),
      mediaFile: json['mediaFile'] as String?,
      mediaType: json['mediaType'] as String?,
      uploadedAt: json['uploaded_at'] as String?,
      profile: (json['profile'] as num?)?.toInt(),
    );

Map<String, dynamic> _$UserProfileMediaToJson(UserProfileMedia instance) =>
    <String, dynamic>{
      'id': instance.id,
      'mediaFile': instance.mediaFile,
      'mediaType': instance.mediaType,
      'uploaded_at': instance.uploadedAt,
      'profile': instance.profile,
    };
