// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'song_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SongResponse _$SongResponseFromJson(Map<String, dynamic> json) => SongResponse(
      message: json['message'] as String,
      status: json['status'] as bool,
      data: Song.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SongResponseToJson(SongResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'status': instance.status,
      'data': instance.data,
    };
