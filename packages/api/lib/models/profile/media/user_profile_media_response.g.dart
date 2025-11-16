// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile_media_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserProfileMediaResponse _$UserProfileMediaResponseFromJson(
        Map<String, dynamic> json) =>
    UserProfileMediaResponse(
      message: json['message'] as String,
      status: json['status'] as bool,
      data: UserProfileMedia.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UserProfileMediaResponseToJson(
        UserProfileMediaResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'status': instance.status,
      'data': instance.data,
    };
