import 'package:api/api.dart';
import 'package:equatable/equatable.dart';
import 'package:api/models/home/status/user_story.dart';

class StatusStates extends Equatable {
  @override
  List<Object?> get props => [];
}

class StatusInitial extends StatusStates {}

class StatusLoading extends StatusStates {}

class StatusFetched extends StatusStates {
  final StatusResponse response;
  final List<UserStory> userStories;

  StatusFetched({required this.response, required this.userStories});
}

class StatusRequestCompleted extends StatusStates {
  final StatusResponse status;
  StatusRequestCompleted({required this.status});
  @override
  List<Object?> get props => [status];
}

class StatusFailure extends StatusStates {
  final String message;
  final bool status;

  StatusFailure({required this.message, required this.status});

  @override
  List<Object?> get props => [message, status];
}
