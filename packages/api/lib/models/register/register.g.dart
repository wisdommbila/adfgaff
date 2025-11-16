// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'register.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Register _$RegisterFromJson(Map<String, dynamic> json) => Register(
      message: json['message'] as String,
      // data: AuthenticatedUser.fromJson(json['data'] as Map<String, dynamic>?),
      status: json['status'] as bool,
    );

Map<String, dynamic> _$RegisterToJson(Register instance) => <String, dynamic>{
      'message': instance.message,
      'status': instance.status,
      // 'data': instance.data,
    };
