import 'package:json_annotation/json_annotation.dart';

part 'reaction.g.dart';

@JsonSerializable()
class Reaction {
  @JsonKey(name: 'like_count')
  final int likeCount;
  @JsonKey(name: 'dislike_count')
  final int dislikeCount;
  @JsonKey(name: 'love_count')
  final int loveCount;
  @JsonKey(name: 'sad_count')
  final int sadCount;
  @JsonKey(name: 'angry_count')
  final int angryCount;

  Reaction({
    required this.likeCount,
    required this.dislikeCount,
    required this.loveCount,
    required this.sadCount,
    required this.angryCount,
  });

  factory Reaction.fromJson(Map<String, dynamic> json) => _$ReactionFromJson(json);

  Map<String, dynamic> toJson() => _$ReactionToJson(this);

  int get totalReactions => likeCount + dislikeCount + loveCount + sadCount + angryCount;
}
