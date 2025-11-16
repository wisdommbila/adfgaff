import 'package:api/api.dart';
import 'package:api/models/polls/polls_list.dart';
import 'package:equatable/equatable.dart';

class EndedPollsStates extends Equatable{
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class FetchingEndedPolls extends EndedPollsStates {}

class EndedPollsFetchedState extends EndedPollsStates {
  final PollsList poll;
  EndedPollsFetchedState({required this.poll});
  @override
  // TODO: implement props
  List<Object?> get props => [poll];
}

class EndedPollsErrorState extends EndedPollsStates {
  final String message;
  final bool status;
  EndedPollsErrorState({required this.status, required this.message});
  @override
  // TODO: implement props
  List<Object?> get props => [error];
}
