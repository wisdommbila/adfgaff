import 'package:api/api.dart';
import 'package:json_annotation/json_annotation.dart';

part 'reactions_data.g.dart';

@JsonSerializable()
class ReactionsData {
  @JsonKey(name: 'user_reactions')
  final List<ProfileInfo> userReactions;
  final Reaction reactions;

  ReactionsData({
    required this.userReactions,
    required this.reactions,
  });

  factory ReactionsData.fromJson(Map<String, dynamic> json) => _$ReactionsDataFromJson(json);

  Map<String, dynamic> toJson() => _$ReactionsDataToJson(this);
}
