// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_status_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserStatusModel _$UserStatusModelFromJson(Map<String, dynamic> json) =>
    UserStatusModel(
      id: (json['id'] as num?)?.toInt(),
      username: json['username'] as String?,
      phoneNumber: json['phone_number'] as String?,
      email: json['email'] as String?,
      referredCode: json['reffered_code'] as String?,
      isVerified: json['is_verified'] as bool?,
      firstName: json['first_name'] as String?,
      lastName: json['last_name'] as String?,
      profile: json['profile'] == null
          ? null
          : ProfileStatusModel.fromJson(
              json['profile'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UserStatusModelToJson(UserStatusModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'username': instance.username,
      'phone_number': instance.phoneNumber,
      'email': instance.email,
      'reffered_code': instance.referredCode,
      'is_verified': instance.isVerified,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'profile': instance.profile?.toJson(),
    };
