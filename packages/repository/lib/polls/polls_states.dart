import 'package:api/api.dart';
import 'package:api/models/polls/polls_list.dart';
import 'package:equatable/equatable.dart';

class PollsState extends Equatable{
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class InitialPollState extends PollsState {}

class CreatingPollState extends PollsState {}

class UpdatingPollState extends PollsState {}

class DeletingPollState extends PollsState {}

class VotingPollState extends PollsState {}

class PromotingPollState extends PollsState {}

class FindingPollState extends PollsState {}

class FindingUserPollState extends PollsState {}

class ClosingPollState extends PollsState {}

class FetchingUserPromotedPollState extends PollsState {}

class FetchingPaidPolls extends PollsState {}

class FetchingPromotedPollsState extends PollsState {}

class PollsCreatedState extends PollsState {
  final PollResponse poll;
  PollsCreatedState({required this.poll});
  @override
  // TODO: implement props
  List<Object?> get props => [poll];
}

class SearchedPollsFetchedState extends PollsState {
  final PollsList poll;
  SearchedPollsFetchedState({required this.poll});
  @override
  // TODO: implement props
  List<Object?> get props => [poll];
}

class SearchedUserPollsFetchedState extends PollsState {
  final PollsList poll;
  SearchedUserPollsFetchedState({required this.poll});
  @override
  // TODO: implement props
  List<Object?> get props => [poll];
}

class UserPromotedPollsFetchedState extends PollsState {
  final PollsList poll;
  UserPromotedPollsFetchedState({required this.poll});
  @override
  // TODO: implement props
  List<Object?> get props => [poll];
}

class PaidPollsFetchedState extends PollsState {
  final PollsList polls;
  PaidPollsFetchedState({required this.polls});
  @override
  // TODO: implement props
  List<Object?> get props => [polls];
}

class PromotedPollsFetchedState extends PollsState {
  final PollsList polls;
  PromotedPollsFetchedState({required this.polls});
  @override
  // TODO: implement props
  List<Object?> get props => [polls];
}

// class PollsUpdatedState extends PollsState {
//   final PollResponse poll;
//   PollsUpdatedState({required this.poll});
//   @override
//   // TODO: implement props
//   List<Object?> get props => [poll];
// }
//
// class PollsFetchedState extends PollsState {
//   final PollsList poll;
//
//   PollsFetchedState({required this.poll});
//
//   @override
//   List<Object?> get props => [poll];
// }

class PollUpdatedState extends PollsState {
  final PollResponse updatedPoll;

  PollUpdatedState({required this.updatedPoll});

  @override
  List<Object?> get props => [updatedPoll];
}

class PollDeletedState extends PollsState {
  final String message;

  PollDeletedState({required this.message});

  @override
  List<Object?> get props => [message];
}

class PollReadState extends PollsState {
  final PollResponse poll;

  PollReadState({required this.poll});

  @override
  List<Object?> get props => [poll];
}

class PollVotedState extends PollsState {
  final PollResponse poll;

  PollVotedState({required this.poll});

  @override
  List<Object?> get props => [poll];
}

class PollPromotedState extends PollsState {
  final PollResponse promotedPoll;

  PollPromotedState({required this.promotedPoll});

  @override
  List<Object?> get props => [promotedPoll];
}

class PollClosedState extends PollsState {
  final PollResponse closedPoll;

  PollClosedState({required this.closedPoll});

  @override
  List<Object?> get props => [closedPoll];
}

// class PollsRequestCompletedState extends PollsState {
//   final String message;
//   final bool status;
//   PollsRequestCompletedState({required this.status, required this.message});
//   @override
//   // TODO: implement props
//   List<Object?> get props => [message, status];
// }

class PollsErrorState extends PollsState {
  final String message;
  final bool status;
  PollsErrorState({required this.status, required this.message});
  @override
  // TODO: implement props
  List<Object?> get props => [error];
}

