// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'file_post_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FilePostModel _$FilePostModelFromJson(Map<String, dynamic> json) =>
    FilePostModel(
      postId: (json['post_id'] as num?)?.toInt() ?? 0,
      fileId: (json['file_id'] as num?)?.toInt() ?? 0,
      file: json['file'] as String,
      fileType: json['file_type'] as String? ?? '',
      fileFormatType: json['file_format_type'] as String? ?? '',
      user: ProfileInfo.fromJson(json['user'] as Map<String, dynamic>?),
      reaction: json['reaction'] == null
          ? null
          : Reaction.fromJson(json['reaction'] as Map<String, dynamic>),
      hashtags: (json['hashtags'] as List<dynamic>)
          .map((e) => Hashtag.fromJson(e as Map<String, dynamic>))
          .toList(),
      taggedUsers: (json['tagged_users'] as List<dynamic>?)
              ?.map((e) => TaggedUser.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      totalCommentCount: (json['total_comment_count'] as num).toInt(),
      userReactions: (json['user_reactions'] as List<dynamic>?)
              ?.map((e) => ProfileInfo.fromJson(e as Map<String, dynamic>?))
              .toList() ??
          [],
      postUrl: json['post_url'] as String? ?? '',
    );

Map<String, dynamic> _$FilePostModelToJson(FilePostModel instance) =>
    <String, dynamic>{
      'post_id': instance.postId,
      'file_id': instance.fileId,
      'file': instance.file,
      'file_type': instance.fileType,
      'file_format_type': instance.fileFormatType,
      'user': instance.user.toJson(),
      'reaction': instance.reaction?.toJson(),
      'hashtags': instance.hashtags.map((e) => e.toJson()).toList(),
      'tagged_users': instance.taggedUsers.map((e) => e.toJson()).toList(),
      'total_comment_count': instance.totalCommentCount,
      'user_reactions': instance.userReactions.map((e) => e.toJson()).toList(),
      'post_url': instance.postUrl,
    };
