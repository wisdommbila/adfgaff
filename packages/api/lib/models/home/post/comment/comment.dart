import 'package:api/api.dart';
import 'package:api/models/home/post/files.dart';
import 'package:json_annotation/json_annotation.dart';


part 'comment.g.dart';

@JsonSerializable()
class Comment {
  final int id;
  final int post;
  final ProfileInfo user;
  @JsonKey(name: 'text_content')
  final String textContent;
  final Files? file;
  @JsonKey(defaultValue: 0)
  int? totalReactions;
  int reactionType;
  bool reacted;
  final Reaction reactions;
  @JsonKey(name: 'created_at')
  final String createdAt;

  Comment({
    required this.id,
    required this.post,
    required this.user,
    required this.textContent,
    this.file,
    this.reacted = false,
    this.reactionType = 0,
    this.totalReactions,
    required this.reactions,
    required this.createdAt,
  });

  factory Comment.fromJson(Map<String, dynamic> json) => _$CommentFromJson(json);
  Map<String, dynamic> toJson() => _$CommentToJson(this);
}
