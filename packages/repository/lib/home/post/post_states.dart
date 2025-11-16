import 'package:api/models/home/post/job_post_model.dart';
import 'package:api/models/home/post/post_model.dart';
import 'package:api/models/home/post/post_response.dart';
import 'package:equatable/equatable.dart';

class PostStates extends Equatable {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class PostInitial extends PostStates {}

class PostLoading extends PostStates {}

class PostCreatedState extends PostStates {
  final PostResponse post;

  PostCreatedState({required this.post});

  @override
  // TODO: implement props
  List<Object?> get props => [post];
}

class PostsFetched extends PostStates {
  final List<PostModel> posts;

  PostsFetched({required this.posts});

  @override
  // TODO: implement props
  List<Object?> get props => [posts];
}

class PostFailure extends PostStates {
  final String message;
  final bool status;

  PostFailure({required this.message, required this.status});

  @override
  // TODO: implement props
  List<Object?> get props => [message, status];
}

class PostRequestCompleted extends PostStates {
  final String message;
  final bool status;
  final Map<String, dynamic>? data;

  PostRequestCompleted(
      {required this.message, required this.status, this.data});

  @override
  // TODO: implement props
  List<Object?> get props => [message, status, data];
}
