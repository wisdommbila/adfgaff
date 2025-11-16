// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'connect_user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ConnectUser _$ConnectUserFromJson(Map<String, dynamic> json) => ConnectUser(
      user: CustomUser.fromJson(json['user'] as Map<String, dynamic>),
      distance: (json['distance'] as num).toDouble(),
      addresses: json['address'] == null
          ? []
          : addressesFromJson(json['address'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ConnectUserToJson(ConnectUser instance) =>
    <String, dynamic>{
      'user': instance.user,
      'distance': instance.distance,
      'address': instance.addresses,
    };
