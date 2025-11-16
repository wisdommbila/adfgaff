import 'package:json_annotation/json_annotation.dart';
import 'comment.dart';

part 'comments.g.dart';

@JsonSerializable()
class Comments {
  final String message;
  final bool status;
  final List<Comment> comments;
  const Comments({
    required this.message,
    required this.status,
    required this.comments,
  });

  factory Comments.fromJson(Map<String, dynamic> json) => _$CommentsFromJson(json);
  Map<String, dynamic> toJson() => _$CommentsToJson(this);
}
