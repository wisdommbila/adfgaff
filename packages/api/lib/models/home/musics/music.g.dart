// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'music.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Music _$MusicFromJson(Map<String, dynamic> json) => Music(
      id: (json['id'] as num).toInt(),
      categoryId: (json['categoryId'] as num?)?.toInt(),
      title: json['title'] as String,
      coverImage: json['cover_image'] as String?,
      audioFile: json['audio_file'] as String?,
      uploadedAt: json['uploaded_at'] as String,
      artist: Artist.fromJson(json['artist'] as Map<String, dynamic>),
      category: Category.fromJson(json['category'] as Map<String, dynamic>),
      likes: (json['likes'] as num?)?.toInt() ?? 0,
      downloads: (json['downloads'] as num?)?.toInt() ?? 0,
      plays: (json['plays'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$MusicToJson(Music instance) => <String, dynamic>{
      'id': instance.id,
      'categoryId': instance.categoryId,
      'title': instance.title,
      'cover_image': instance.coverImage,
      'audio_file': instance.audioFile,
      'uploaded_at': instance.uploadedAt,
      'artist': instance.artist,
      'category': instance.category,
      'likes': instance.likes,
      'downloads': instance.downloads,
      'plays': instance.plays,
    };
