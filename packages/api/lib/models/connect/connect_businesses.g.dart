// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'connect_businesses.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ConnectBusinesses _$ConnectBusinessesFromJson(Map<String, dynamic> json) =>
    ConnectBusinesses(
      message: json['message'] as String,
      data: (json['data'] as List<dynamic>)
          .map((e) => BusinessAccount.fromJson(e as Map<String, dynamic>))
          .toList(),
      status: json['status'] as bool,
    );

Map<String, dynamic> _$ConnectBusinessesToJson(ConnectBusinesses instance) =>
    <String, dynamic>{
      'message': instance.message,
      'status': instance.status,
      'data': instance.data,
    };
