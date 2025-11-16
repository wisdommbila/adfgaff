// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostModel _$PostModelFromJson(Map<String, dynamic> json) => PostModel(
      id: (json['id'] as num).toInt(),
      textContent: json['text_content'] as String? ?? '',
      files: (json['files'] as List<dynamic>)
          .map((e) => Files.fromJson(e as Map<String, dynamic>))
          .toList(),
      location: json['location'] as String? ?? '',
      hashtags: (json['hashtags'] as List<dynamic>)
          .map((e) => Hashtag.fromJson(e as Map<String, dynamic>))
          .toList(),
      taggedUsers: (json['tagged_users'] as List<dynamic>?)
              ?.map((e) => TaggedUser.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      userReactions: (json['user_reactions'] as List<dynamic>?)
              ?.map((e) => ProfileInfo.fromJson(e as Map<String, dynamic>?))
              .toList() ??
          [],
      reaction: json['reaction'] == null
          ? null
          : Reaction.fromJson(json['reaction'] as Map<String, dynamic>),
      isBusinessPost: json['is_business_post'] as bool? ?? false,
      isPersonalPost: json['is_personal_post'] as bool? ?? false,
      isRepost: json['is_repost'] as bool? ?? false,
      isJobPost: json['is_job_post'] as bool? ?? false,
      totalCommentCount: (json['total_comment_count'] as num?)?.toInt() ?? 0,
      repost: json['repost'] == null
          ? null
          : PostModel.fromJson(json['repost'] as Map<String, dynamic>),
      jobDetails: json['jobDetails'] ?? 'job_details',
      user: ProfileInfo.fromJson(json['user'] as Map<String, dynamic>?),
      createdAt: json['created_at'] as String? ?? '',
      postUrl: json['post_url'] as String? ?? '',
    );

Map<String, dynamic> _$PostModelToJson(PostModel instance) => <String, dynamic>{
      'id': instance.id,
      'user': instance.user.toJson(),
      'text_content': instance.textContent,
      'files': instance.files.map((e) => e.toJson()).toList(),
      'location': instance.location,
      'hashtags': instance.hashtags.map((e) => e.toJson()).toList(),
      'total_comment_count': instance.totalCommentCount,
      'tagged_users': instance.taggedUsers.map((e) => e.toJson()).toList(),
      'user_reactions': instance.userReactions.map((e) => e.toJson()).toList(),
      'reaction': instance.reaction?.toJson(),
      'is_business_post': instance.isBusinessPost,
      'is_personal_post': instance.isPersonalPost,
      'is_repost': instance.isRepost,
      'is_job_post': instance.isJobPost,
      'repost': instance.repost?.toJson(),
      'jobDetails': instance.jobDetails,
      'created_at': instance.createdAt,
      'post_url': instance.postUrl,
    };
