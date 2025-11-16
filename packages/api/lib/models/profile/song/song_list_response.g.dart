// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'song_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SongListResponse _$SongListResponseFromJson(Map<String, dynamic> json) =>
    SongListResponse(
      message: json['message'] as String,
      status: json['status'] as bool,
      data: (json['data'] as List<dynamic>)
          .map((e) => Song.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SongListResponseToJson(SongListResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'status': instance.status,
      'data': instance.data,
    };
