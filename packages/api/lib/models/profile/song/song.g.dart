// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'song.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Song _$SongFromJson(Map<String, dynamic> json) => Song(
      id: (json['id'] as num?)?.toInt(),
      categoryId: (json['category_id'] as num?)?.toInt(),
      songTitle: json['title'] as String?,
      coverImage: json['cover_image'] as String?,
      audioFile: json['audio_file'] as String?,
      uploadedAt: json['uploaded_at'] as String?,
      artist: (json['artist'] as num?)?.toInt(),
      category: (json['category'] as num?)?.toInt(),
      likes: (json['likes'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
      downloads: (json['downloads'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
      plays: (json['plays'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
    );

Map<String, dynamic> _$SongToJson(Song instance) => <String, dynamic>{
      'id': instance.id,
      'category_id': instance.categoryId,
      'title': instance.songTitle,
      'cover_image': instance.coverImage,
      'audio_file': instance.audioFile,
      'uploaded_at': instance.uploadedAt,
      'artist': instance.artist,
      'category': instance.category,
      'likes': instance.likes,
      'downloads': instance.downloads,
      'plays': instance.plays,
    };
