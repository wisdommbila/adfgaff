// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'common.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Common _$CommonFromJson(Map<String, dynamic> json) => Common(
      message: json['message'] as String,
      status: json['status'] as bool? ?? true,
    );

Map<String, dynamic> _$CommonToJson(Common instance) => <String, dynamic>{
      'message': instance.message,
      'status': instance.status,
    };
