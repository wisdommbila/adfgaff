// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tagged_user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TaggedUser _$TaggedUserFromJson(Map<String, dynamic> json) => TaggedUser(
      id: (json['id'] as num).toInt(),
      username: json['username'] as String,
    );

Map<String, dynamic> _$TaggedUserToJson(TaggedUser instance) =>
    <String, dynamic>{
      'id': instance.id,
      'username': instance.username,
    };
