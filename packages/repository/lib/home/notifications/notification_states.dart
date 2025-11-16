import 'package:api/api.dart';
import 'package:equatable/equatable.dart';

class NotificationStates extends Equatable {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class NotificationInitialState extends NotificationStates {}

class NotificationLoadingState extends NotificationStates {}

class NotificationLoadedState extends NotificationStates {
  final Notifications notifications;
  NotificationLoadedState({required this.notifications});
  @override
  // TODO: implement props
  List<Object?> get props => [notifications];
}

class NotificationRequestCompletedState extends NotificationStates {
  final String message;
  NotificationRequestCompletedState({required this.message});
}

class NotificationFailure extends NotificationStates {
  final String message;
  final bool status;

  NotificationFailure({required this.message, required this.status});

  @override
  // TODO: implement props
  List<Object?> get props => [message, status];
}
