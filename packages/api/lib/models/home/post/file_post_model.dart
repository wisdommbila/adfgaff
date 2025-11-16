import 'package:api/api.dart';
import 'package:json_annotation/json_annotation.dart';

part 'file_post_model.g.dart';

@JsonSerializable(explicitToJson: true)
class FilePostModel {
  @JsonKey(defaultValue: 0, name: 'post_id')
  final int postId;
  @JsonKey(defaultValue: 0, name: 'file_id')
  final int fileId;
  final String file;
  @JsonKey(name: 'file_type', defaultValue: '')
  final String fileType;
  @JsonKey(name: 'file_format_type', defaultValue: '')
  final String fileFormatType;
  final ProfileInfo user;
  final Reaction? reaction;
  final List<Hashtag> hashtags;
  @JsonKey(name: 'tagged_users', defaultValue: [])
  final List<TaggedUser> taggedUsers;
  @JsonKey(name: 'total_comment_count')
  final int totalCommentCount;
  @JsonKey(name: 'user_reactions', defaultValue: [])
  final List<ProfileInfo> userReactions;
  @JsonKey(name: 'post_url', defaultValue: '')
  final String postUrl;

  FilePostModel({
    required this.postId,
    required this.fileId,
    required this.file,
    required this.fileType,
    required this.fileFormatType,
    required this.user,
    required this.reaction,
    required this.hashtags,
    required this.taggedUsers,
    required this.totalCommentCount,
    required this.userReactions,
    required this.postUrl,
  });

  factory FilePostModel.fromJson(Map<String, dynamic> json) =>
      _$FilePostModelFromJson(json);

  Map<String, dynamic> toJson() => _$FilePostModelToJson(this);
}
