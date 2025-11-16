// user_reward_response.dart
import 'package:json_annotation/json_annotation.dart';
import 'user_reward.dart';

part 'user_reward_response.g.dart';

@JsonSerializable()
class UserRewardResponse {
  final String message;
  final bool status;
  final UserReward data;

  UserRewardResponse({
    required this.message,
    required this.status,
    required this.data,
  });

  factory UserRewardResponse.fromJson(Map<String, dynamic> json) =>
      _$UserRewardResponseFromJson(json);

  Map<String, dynamic> toJson() => _$UserRewardResponseToJson(this);
}
