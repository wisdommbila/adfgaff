import 'package:json_annotation/json_annotation.dart';

part 'reaction_model.g.dart';

@JsonSerializable()
class ReactionModel {
  final int c;
  final int user;
  @JsonKey(name: 'reaction_type')
  final int reactionType;
  @JsonKey(name: 'created_at')
  final String createdAt;

  ReactionModel({
    required this.c,
    required this.user,
    required this.reactionType,
    required this.createdAt,
  });

  factory ReactionModel.fromJson(Map<String, dynamic> json) =>
      _$ReactionModelFromJson(json);

  Map<String, dynamic> toJson() => _$ReactionModelToJson(this);
}
