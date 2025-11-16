// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'comment.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Comment _$CommentFromJson(Map<String, dynamic> json) => Comment(
      id: (json['id'] as num).toInt(),
      post: (json['post'] as num).toInt(),
      user: ProfileInfo.fromJson(json['user'] as Map<String, dynamic>?),
      textContent: json['text_content'] as String,
      file: json['file'] == null
          ? null
          : Files.fromJson(json['file'] as Map<String, dynamic>),
      reacted: json['reacted'] as bool? ?? false,
      reactionType: (json['reactionType'] as num?)?.toInt() ?? 0,
      totalReactions: (json['totalReactions'] as num?)?.toInt() ?? 0,
      reactions: Reaction.fromJson(json['reactions'] as Map<String, dynamic>),
      createdAt: json['created_at'] as String,
    );

Map<String, dynamic> _$CommentToJson(Comment instance) => <String, dynamic>{
      'id': instance.id,
      'post': instance.post,
      'user': instance.user,
      'text_content': instance.textContent,
      'file': instance.file,
      'totalReactions': instance.totalReactions,
      'reactionType': instance.reactionType,
      'reacted': instance.reacted,
      'reactions': instance.reactions,
      'created_at': instance.createdAt,
    };
