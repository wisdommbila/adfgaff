import 'package:api/api.dart';
import 'package:equatable/equatable.dart';

abstract class RewardState extends Equatable {}

class RewardInitial extends RewardState {
  @override
  List<Object?> get props => [];
}

class RewardLoading extends RewardState {
  @override
  List<Object?> get props => [];
}

class UserRewardsLoadedState extends RewardState {
  final UserRewardListResponse rewards;

  UserRewardsLoadedState(this.rewards);

  @override
  List<Object?> get props => [rewards];
}

class UserRewardLoadedState extends RewardState {
  final UserRewardResponse reward;

  UserRewardLoadedState(this.reward);

  @override
  List<Object?> get props => [reward];
}

class RewardRequestCompletedState extends RewardState {
  final String message;
  final bool status;

  RewardRequestCompletedState({required this.message, required this.status});

  @override
  List<Object?> get props => [message, status];
}

class RewardFailure extends RewardState {
  final String message;
  final bool status;

  RewardFailure({required this.message, required this.status});

  @override
  List<Object?> get props => [message, status];
}
