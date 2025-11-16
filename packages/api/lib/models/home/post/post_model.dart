import 'package:api/api.dart';
import 'package:json_annotation/json_annotation.dart';

import 'files.dart';

part 'post_model.g.dart';

@JsonSerializable(explicitToJson: true)
class PostModel {
  final int id;
  final ProfileInfo user;

  @JsonKey(name: 'text_content', defaultValue: '')
  final String textContent;

  final List<Files> files;

  @JsonKey(defaultValue: '')
  final String location;

  final List<Hashtag> hashtags;

  @JsonKey(defaultValue: 0, name: 'total_comment_count')
  final int totalCommentCount;

  @JsonKey(name: 'tagged_users', defaultValue: [])
  final List<TaggedUser> taggedUsers;

  @JsonKey(name: 'user_reactions', defaultValue: [])
  final List<ProfileInfo> userReactions;

  final Reaction? reaction;

  @JsonKey(name: 'is_business_post', defaultValue: false)
  final bool isBusinessPost;

  @JsonKey(name: 'is_personal_post', defaultValue: false)
  final bool isPersonalPost;

  @JsonKey(name: 'is_repost', defaultValue: false)
  final bool isRepost;

  @JsonKey(name: 'is_job_post', defaultValue: false)
  final bool isJobPost;

  final PostModel? repost;

  @JsonKey(defaultValue: 'job_details')
  final dynamic jobDetails;

  @JsonKey(name: 'created_at', defaultValue: '')
  final String createdAt;

  @JsonKey(name: 'post_url', defaultValue: '')
  final String postUrl;

  PostModel({
    required this.id,
    required this.textContent,
    required this.files,
    required this.location,
    required this.hashtags,
    required this.taggedUsers,
    required this.userReactions,
    required this.reaction,
    required this.isBusinessPost,
    required this.isPersonalPost,
    required this.isRepost,
    required this.isJobPost,
    required this.totalCommentCount,
    this.repost,
    this.jobDetails,
    required this.user,
    required this.createdAt,
    required this.postUrl,
  });

  factory PostModel.fromJson(Map<String, dynamic> json) =>
      _$PostModelFromJson(json);

  Map<String, dynamic> toJson() => _$PostModelToJson(this);
}
