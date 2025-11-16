// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'status.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Status _$StatusFromJson(Map<String, dynamic> json) => Status(
      id: (json['id'] as num?)?.toInt(),
      caption: json['caption'] as String?,
      taggedUsers: (json['taggedUsers'] as List<dynamic>?)
          ?.map((e) => TaggedUser.fromJson(e as Map<String, dynamic>))
          .toList(),
      file: json['file'] as String?,
      createdAt: json['created_at'] as String?,
      user: json['user'] == null
          ? null
          : UserStatusModel.fromJson(json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$StatusToJson(Status instance) => <String, dynamic>{
      'id': instance.id,
      'caption': instance.caption,
      'user': instance.user,
      'taggedUsers': instance.taggedUsers,
      'file': instance.file,
      'created_at': instance.createdAt,
    };
