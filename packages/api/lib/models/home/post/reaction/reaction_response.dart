import 'package:json_annotation/json_annotation.dart';

part 'reaction_response.g.dart';

@JsonSerializable()
class ReactionResponse {
  final bool status;
  final String message;

  const ReactionResponse({required this.status, required this.message});

  factory ReactionResponse.fromJson(Map<String, dynamic> json) => _$ReactionResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ReactionResponseToJson(this);
}
