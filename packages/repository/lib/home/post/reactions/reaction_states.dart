import 'package:api/api.dart';
import 'package:equatable/equatable.dart';

class ReactionStates extends Equatable {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class ReactionInitial extends ReactionStates {}

class ReactionLoading extends ReactionStates {}

class ReactionsFetched extends ReactionStates {
  final Reactions reactions;

  ReactionsFetched({required this.reactions});
  @override
  // TODO: implement props
  List<Object?> get props => [Reactions];
}

class ReactionDeleted extends ReactionStates {
  final String message;
  final bool status;

  ReactionDeleted({required this.message, required this.status});

  @override
  // TODO: implement props
  List<Object?> get props => [message, status];
}

class ReactionAdded extends ReactionStates {
  final String message;
  final bool status;

  ReactionAdded({required this.message, required this.status});

  @override
  // TODO: implement props
  List<Object?> get props => [message, status];
}

class ReactionFailure extends ReactionStates {
  final String message;
  final bool status;

  ReactionFailure({required this.message, required this.status});

  @override
  // TODO: implement props
  List<Object?> get props => [message, status];
}
