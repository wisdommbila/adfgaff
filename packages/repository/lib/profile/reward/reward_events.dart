import 'package:equatable/equatable.dart';

abstract class RewardEvent extends Equatable {}

class GetUserRewardsEvent extends RewardEvent {
  final String token;

  GetUserRewardsEvent(this.token);

  @override
  List<Object?> get props => [token];
}

class ClaimRewardEvent extends RewardEvent {
  final String token;
  final Map<String, dynamic> data;
  ClaimRewardEvent({required this.token,required this.data});

  @override
  List<Object?> get props => [token, data];
}

class ReadUserRewardEvent extends RewardEvent {
  final String token;
  final int rewardId;

  ReadUserRewardEvent(this.token, this.rewardId);

  @override
  List<Object?> get props => [token, rewardId];
}
