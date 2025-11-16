// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LoginData _$LoginDataFromJson(Map<String, dynamic> json) => LoginData(
      user: ProfileInfo.fromJson(json['user'] as Map<String, dynamic>?),
      token: json['token'] as String,
      refresh: json['refresh'] as String,
      lastLogin: json['last_login'] as String?,
    );

Map<String, dynamic> _$LoginDataToJson(LoginData instance) => <String, dynamic>{
      'user': instance.user,
      'token': instance.token,
      'refresh': instance.refresh,
      'last_login': instance.lastLogin,
    };
