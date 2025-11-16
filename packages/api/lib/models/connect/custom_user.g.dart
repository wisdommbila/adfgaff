// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'custom_user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CustomUser _$CustomUserFromJson(Map<String, dynamic> json) => CustomUser(
      id: (json['id'] as num).toInt(),
      username: json['username'] as String,
      phoneNumber: json['phone_number'] as String? ?? '',
      email: json['email'] as String,
      isVerified: json['is_verified'] as bool? ?? false,
      firstName: json['first_name'] as String? ?? '',
      lastName: json['last_name'] as String? ?? '',
      profile: ConnectProfile.fromJson(json['profile'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CustomUserToJson(CustomUser instance) =>
    <String, dynamic>{
      'id': instance.id,
      'username': instance.username,
      'phone_number': instance.phoneNumber,
      'email': instance.email,
      'is_verified': instance.isVerified,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'profile': instance.profile,
    };
