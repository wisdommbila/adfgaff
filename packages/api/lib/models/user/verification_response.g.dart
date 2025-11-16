// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'verification_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VerificationResponse _$VerificationResponseFromJson(
        Map<String, dynamic> json) =>
    VerificationResponse(
      message: json['message'] as String,
      status: json['status'] as bool,
      data: VerificationData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$VerificationResponseToJson(
        VerificationResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'status': instance.status,
      'data': instance.data,
    };

VerificationData _$VerificationDataFromJson(Map<String, dynamic> json) =>
    VerificationData(
      id: (json['id'] as num).toInt(),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      createdAt: DateTime.parse(json['created_at'] as String),
      legalName: json['legal_name'] as String,
      work: json['work'] as String,
      link1: json['link1'] as String,
      link2: json['link2'] as String,
      link3: json['link3'] as String,
      isCompleted: json['is_completed'] as bool,
      idImage: json['id_image'] as String,
    );

Map<String, dynamic> _$VerificationDataToJson(VerificationData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'updated_at': instance.updatedAt.toIso8601String(),
      'created_at': instance.createdAt.toIso8601String(),
      'legal_name': instance.legalName,
      'work': instance.work,
      'link1': instance.link1,
      'link2': instance.link2,
      'link3': instance.link3,
      'is_completed': instance.isCompleted,
      'id_image': instance.idImage,
    };
