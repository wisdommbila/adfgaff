import 'package:equatable/equatable.dart';

class PostEvents extends Equatable {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class CreatePost extends PostEvents {
  final String token;
  final Map<String, dynamic> data;
  CreatePost({required this.token, required this.data});
  @override
  // TODO: implement props
  List<Object?> get props => [token, data];
}

class CreatePostWithProgress extends PostEvents {
  final String token;
  final Map<String, dynamic> data;
  final Function(double progress) onProgress;

  CreatePostWithProgress({
    required this.token,
    required this.data,
    required this.onProgress,
  });
}

class CreateRePost extends PostEvents {
  final String token;
  final String postId;
  final Map<String, dynamic> data;
  CreateRePost({required this.token, required this.postId, required this.data});
  @override
  // TODO: implement props
  List<Object?> get props => [token, postId, data];
}

class EditPost extends PostEvents {
  final String token;
  final String postId;
  final Map<String, dynamic> data;
  EditPost({required this.token, required this.postId, required this.data});
  @override
  List<Object?> get props => [token, postId, data];
}

class DeletePost extends PostEvents {
  final String token;
  final String postId;
  DeletePost({required this.token, required this.postId});
  @override
  List<Object?> get props => [token, postId];
}

class FetchHomeFeeds extends PostEvents {
  final String token;
  final bool isAutoRefresh;
  FetchHomeFeeds({required this.token, this.isAutoRefresh = false});
}

class ReportPost extends PostEvents {
  final String token;
  final Map<String, dynamic> data;
  ReportPost({required this.token, required this.data});
  @override
  List<Object?> get props => [token, data];
}

class PromotePost extends PostEvents {
  final String token;
  final Map<String, dynamic> data;
  PromotePost({required this.token, required this.data});
  @override
  // TODO: implement props
  List<Object?> get props => [token, data];
}

class SavePost extends PostEvents {
  final String token;
  final String postId;
  SavePost({required this.token, required this.postId});
  @override
  // TODO: implement props
  List<Object?> get props => [token, postId];
}

class GetUserPosts extends PostEvents {
  final String token;
  final String? filter;
  GetUserPosts({required this.token, this.filter});
  @override
  // TODO: implement props
  List<Object?> get props => [token, filter];
}

class GetAUserPosts extends PostEvents {
  final String token;
  final String? filter;
  final String profileId;
  GetAUserPosts({required this.token, required this.profileId, this.filter});
  @override
  // TODO: implement props
  List<Object?> get props => [token, profileId, filter];
}

class ApplyToJob extends PostEvents {
  final String token;
  final String jobId;
  ApplyToJob({required this.token, required this.jobId});
  @override
  // TODO: implement props
  List<Object?> get props => [token, jobId];
}
