import 'package:api/api.dart';
import 'package:api/models/polls/polls_list.dart';
import 'package:equatable/equatable.dart';

class AllPollsState extends Equatable{
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class AllPollsErrorState extends AllPollsState {
  final String message;
  final bool status;
  AllPollsErrorState({required this.status, required this.message});
  @override
  // TODO: implement props
  List<Object?> get props => [error];
}

class FetchingAllPollsState extends AllPollsState {}

class AllPollsFetchedState extends AllPollsState {
  final PollsList poll;
  AllPollsFetchedState({required this.poll});
  @override
  // TODO: implement props
  List<Object?> get props => [poll];
}
