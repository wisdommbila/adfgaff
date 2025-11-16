// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'users.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Users _$UsersFromJson(Map<String, dynamic> json) => Users(
      message: json['message'] as String,
      data: (json['data'] as List<dynamic>)
          .map((e) => ProfileInfo.fromJson(e as Map<String, dynamic>?))
          .toList(),
      status: json['status'] as bool,
    );

Map<String, dynamic> _$UsersToJson(Users instance) => <String, dynamic>{
      'message': instance.message,
      'status': instance.status,
      'data': instance.data,
    };
