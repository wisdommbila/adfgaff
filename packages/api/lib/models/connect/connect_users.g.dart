// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'connect_users.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ConnectUsers _$ConnectUsersFromJson(Map<String, dynamic> json) => ConnectUsers(
      results: (json['results'] as List<dynamic>)
          .map((e) => ConnectUser.fromJson(e as Map<String, dynamic>))
          .toList(),
      status: json['status'] as bool,
    );

Map<String, dynamic> _$ConnectUsersToJson(ConnectUsers instance) =>
    <String, dynamic>{
      'status': instance.status,
      'results': instance.results,
    };
