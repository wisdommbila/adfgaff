// user_reward_list_response.dart
import 'package:json_annotation/json_annotation.dart';
import 'user_reward.dart';

part 'user_reward_list_response.g.dart';

@JsonSerializable()
class UserRewardListResponse {
  final String message;
  final bool status;
  final List<UserReward> data;

  UserRewardListResponse({
    required this.message,
    required this.status,
    required this.data,
  });

  factory UserRewardListResponse.fromJson(Map<String, dynamic> json) =>
      _$UserRewardListResponseFromJson(json);

  Map<String, dynamic> toJson() => _$UserRewardListResponseToJson(this);
}
