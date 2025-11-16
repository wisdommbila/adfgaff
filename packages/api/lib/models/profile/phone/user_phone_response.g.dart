// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_phone_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserPhoneResponse _$UserPhoneResponseFromJson(Map<String, dynamic> json) =>
    UserPhoneResponse(
      message: json['message'] as String,
      status: json['status'] as bool,
      data: UserPhone.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UserPhoneResponseToJson(UserPhoneResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'status': instance.status,
      'data': instance.data,
    };
