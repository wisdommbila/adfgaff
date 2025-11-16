import 'package:api/api.dart';
import 'package:api/models/polls/polls_list.dart';
import 'package:equatable/equatable.dart';

class SuggestedPollsState extends Equatable{
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class FetchingSuggestedPollsState extends SuggestedPollsState {}

class SuggestedPollsFetchedState extends SuggestedPollsState {
  final PollsList polls;
  SuggestedPollsFetchedState({required this.polls});
  @override
  // TODO: implement props
  List<Object?> get props => [polls];
}

class SuggestedPollsErrorState extends SuggestedPollsState {
  final String message;
  final bool status;
  SuggestedPollsErrorState({required this.status, required this.message});
  @override
  // TODO: implement props
  List<Object?> get props => [error];
}

