import 'package:api/api.dart';
import 'package:bloc/bloc.dart';

import 'reward_events.dart';
import 'reward_states.dart';

class RewardsBloc extends Bloc<RewardEvent, RewardState> {
  final ProfileCalls profileCalls;

  RewardsBloc({required this.profileCalls}) : super(RewardInitial()) {
    on<GetUserRewardsEvent>((event, emit) async {
      emit(RewardLoading());
      try {
        final rewards = await profileCalls.getUserRewards(event.token);
        emit(UserRewardsLoadedState(rewards));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(RewardFailure(message: e.message, status: e.status));
        } else {
          emit(RewardFailure(message: e.toString(), status: false));
        }
      }
    });

    on<ClaimRewardEvent>((event, emit) async {
      emit(RewardLoading());
      try {
        final reward = await profileCalls.claimReward(event.token, event.data);
        emit(
          RewardRequestCompletedState(
            status: reward['status'],
            message: reward['message'],
          ),
        );
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(RewardFailure(message: e.message, status: e.status));
        } else {
          emit(RewardFailure(message: e.toString(), status: false));
        }
      }
    });

    on<ReadUserRewardEvent>((event, emit) async {
      emit(RewardLoading());
      try {
        final reward =
            await profileCalls.readUserReward(event.token, event.rewardId);
        emit(UserRewardLoadedState(reward));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(RewardFailure(message: e.message, status: e.status));
        } else {
          emit(RewardFailure(message: e.toString(), status: false));
        }
      }
    });
  }
}
