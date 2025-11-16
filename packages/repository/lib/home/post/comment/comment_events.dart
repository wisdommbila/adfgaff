import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';

class CommentEvents extends Equatable {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class GetPostComments extends CommentEvents {
  final String token;
  final String postId;
  GetPostComments({required this.token, required this.postId});

  @override
  // TODO: implement props
  List<Object?> get props => [token, postId];
}

class AddComment extends CommentEvents {
  final String token;
  final String postId;
  final FormData data;
  AddComment({required this.token, required this.postId, required this.data});

  @override
  // TODO: implement props
  List<Object?> get props => [token, postId, data];
}
