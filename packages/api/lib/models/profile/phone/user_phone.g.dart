// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_phone.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserPhone _$UserPhoneFromJson(Map<String, dynamic> json) => UserPhone(
      id: (json['id'] as num?)?.toInt(),
      phoneName: json['phone_name'] as String?,
      category: json['category'] as String?,
      idNumber: json['id_number'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
      profile: json['profile'] == null
          ? null
          : ProfileInfo.fromJson(json['profile'] as Map<String, dynamic>?),
    );

Map<String, dynamic> _$UserPhoneToJson(UserPhone instance) => <String, dynamic>{
      'id': instance.id,
      'phone_name': instance.phoneName,
      'category': instance.category,
      'id_number': instance.idNumber,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'profile': instance.profile,
    };
