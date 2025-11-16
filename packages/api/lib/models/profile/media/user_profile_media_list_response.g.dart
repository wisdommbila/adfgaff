// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile_media_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserProfileMediaListResponse _$UserProfileMediaListResponseFromJson(
        Map<String, dynamic> json) =>
    UserProfileMediaListResponse(
      message: json['message'] as String,
      status: json['status'] as bool,
      data: (json['data'] as List<dynamic>)
          .map((e) => UserProfileMedia.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$UserProfileMediaListResponseToJson(
        UserProfileMediaListResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'status': instance.status,
      'data': instance.data,
    };
