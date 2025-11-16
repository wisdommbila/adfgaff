// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'musics.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Musics _$MusicsFromJson(Map<String, dynamic> json) => Musics(
      status: json['status'] as bool,
      message: json['message'] as String,
      data: (json['data'] as List<dynamic>)
          .map((e) => Music.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$MusicsToJson(Musics instance) => <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };
