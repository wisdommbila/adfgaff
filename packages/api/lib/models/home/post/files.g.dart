// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'files.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Files _$FilesFromJson(Map<String, dynamic> json) => Files(
      postId: (json['post_id'] as num?)?.toInt() ?? 0,
      fileId: (json['file_id'] as num?)?.toInt() ?? 0,
      file: json['file'] as String,
      fileType: json['file_type'] as String? ?? '',
      fileFormatType: json['file_format_type'] as String? ?? '',
    );

Map<String, dynamic> _$FilesToJson(Files instance) => <String, dynamic>{
      'post_id': instance.postId,
      'file_id': instance.fileId,
      'file': instance.file,
      'file_type': instance.fileType,
      'file_format_type': instance.fileFormatType,
    };
