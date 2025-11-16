import 'package:json_annotation/json_annotation.dart';
import 'comment.dart';

part 'comment_response.g.dart';

@JsonSerializable()
class CommentResponse {
  final bool status;
  final String message;
  final Comment? comment;

  const CommentResponse({
    required this.status,
    required this.message,
    required this.comment,
  });

  factory CommentResponse.fromJson(Map<String, dynamic> json) =>
      _$CommentResponseFromJson(json);
  Map<String, dynamic> toJson() => _$CommentResponseToJson(this);
}
