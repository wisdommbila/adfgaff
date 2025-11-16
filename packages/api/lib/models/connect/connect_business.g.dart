// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'connect_business.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ConnectBusiness _$ConnectBusinessFromJson(Map<String, dynamic> json) =>
    ConnectBusiness(
      message: json['message'] as String,
      data: (json['data'] as List<dynamic>)
          .map((e) => BusinessAccount.fromJson(e as Map<String, dynamic>))
          .toList(),
      status: json['status'] as bool,
    );

Map<String, dynamic> _$ConnectBusinessToJson(ConnectBusiness instance) =>
    <String, dynamic>{
      'message': instance.message,
      'status': instance.status,
      'data': instance.data,
    };
