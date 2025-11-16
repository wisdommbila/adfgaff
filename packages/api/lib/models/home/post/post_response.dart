import 'package:api/models/home/post/post_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'post_response.g.dart';

@JsonSerializable()
class PostResponse {
  final String message;
  final bool status;
  final PostModel? post;

  const PostResponse({
    required this.message,
    required this.status,
    required this.post,
  });

  factory PostResponse.fromJson(Map<String, dynamic> json) =>
      _$PostResponseFromJson(json);

  Map<String, dynamic> toJson() => _$PostResponseToJson(this);
}
