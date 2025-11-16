// user_reward.dart
import 'package:json_annotation/json_annotation.dart';

part 'user_reward.g.dart';

@JsonSerializable()
class UserReward {
  final int? id;
  final String? acknowledge;
  final double? point;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  UserReward({
    this.id,
    this.acknowledge,
    this.point,
    this.createdAt,
    this.updatedAt,
  });

  factory UserReward.fromJson(Map<String, dynamic> json) =>
      _$UserRewardFromJson(json);

  Map<String, dynamic> toJson() => _$UserRewardToJson(this);
}
