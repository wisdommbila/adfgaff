import 'package:api/api.dart';
import 'package:equatable/equatable.dart';

class CommentStates extends Equatable {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class CommentInitial extends CommentStates {}

class CommentLoading extends CommentStates {}

class CommentFetched extends CommentStates {
  final Comments comments;

  CommentFetched({required this.comments});
  @override
  // TODO: implement props
  List<Object?> get props => [comments];
}

class CommentDeleted extends CommentStates {
  final String message;
  final bool status;

  CommentDeleted({required this.message, required this.status});

  @override
  // TODO: implement props
  List<Object?> get props => [message, status];
}

class CommentAdded extends CommentStates {
  final String message;
  final bool status;
  final Comment comment;
  CommentAdded({required this.message, required this.status, required this.comment,});

  @override
  // TODO: implement props
  List<Object?> get props => [message, status, comment];
}

class CommentFailure extends CommentStates {
  final String message;
  final bool status;

  CommentFailure({required this.message, required this.status});

  @override
  // TODO: implement props
  List<Object?> get props => [message, status];
}
