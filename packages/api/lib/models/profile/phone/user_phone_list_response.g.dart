// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_phone_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserPhoneListResponse _$UserPhoneListResponseFromJson(
        Map<String, dynamic> json) =>
    UserPhoneListResponse(
      message: json['message'] as String,
      status: json['status'] as bool,
      data: (json['data'] as List<dynamic>)
          .map((e) => UserPhone.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$UserPhoneListResponseToJson(
        UserPhoneListResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'status': instance.status,
      'data': instance.data,
    };
