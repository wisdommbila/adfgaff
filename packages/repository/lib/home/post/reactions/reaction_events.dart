import 'package:equatable/equatable.dart';

class ReactionEvents extends Equatable {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class GetPostReactions extends ReactionEvents {
  final String token;
  final String postId;
  GetPostReactions({required this.token, required this.postId});

  @override
  // TODO: implement props
  List<Object?> get props => [token, postId];
}

class AddReaction extends ReactionEvents {
  final String token;
  final String postId;
  final Map<String, dynamic> data;
    AddReaction({required this.token, required this.postId, required this.data});

  @override
  // TODO: implement props
  List<Object?> get props => [token, postId, data];
}

class RemoveReaction extends ReactionEvents {
  final String token;
  final String postId;
  final Map<String, dynamic> data;
  RemoveReaction({required this.token, required this.postId, required this.data});

  @override
  // TODO: implement props
  List<Object?> get props => [token, postId, data];
}
