import 'package:api/api.dart';
import 'package:api/models/polls/polls_list.dart';
import 'package:equatable/equatable.dart';

class ActivePollsState extends Equatable{
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class FetchingActivePollsState extends ActivePollsState {}

class ActivePollsFetchedState extends ActivePollsState {
  final PollsList poll;
  ActivePollsFetchedState({required this.poll});
  @override
  // TODO: implement props
  List<Object?> get props => [poll];
}

class ActivePollsErrorState extends ActivePollsState {
  final String message;
  final bool status;
  ActivePollsErrorState({required this.status, required this.message});
  @override
  // TODO: implement props
  List<Object?> get props => [error];
}

