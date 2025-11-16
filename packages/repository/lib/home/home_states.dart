import 'package:api/models/home/post/job_post_model.dart';
import 'package:equatable/equatable.dart';

class HomeStates extends Equatable {
  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeStates {}

class HomeLoading extends HomeStates {}

class HomeFeedsFetched extends HomeStates {
  final List feeds;

  HomeFeedsFetched({required this.feeds});
  @override
  List<Object?> get props => [feeds];
}

class UpdateTokenState extends HomeStates {
  final bool response;

  UpdateTokenState({required this.response});
  @override
  List<Object?> get props => [response];
}

class JobPostsFetched extends HomeStates {
  final List<JobPost> posts;

  JobPostsFetched({required this.posts});
  @override
  List<Object?> get props => [posts];
}

class HomeRequestDone extends HomeStates {
  final String message;
  final bool status;

  HomeRequestDone({required this.message, required this.status});

  @override
  List<Object?> get props => [message, status];
}

class HomeFailure extends HomeStates {
  final String message;
  final bool status;

  HomeFailure({required this.message, required this.status});

  @override
  List<Object?> get props => [message, status];
}

class HomeMoreFeedsLoaded extends HomeStates {
  final List allFeeds;
  final List newFeeds;

  HomeMoreFeedsLoaded({
    required this.allFeeds,
    required this.newFeeds,
  });

  @override
  List<Object?> get props => [allFeeds, newFeeds];
}

class JobMorePostsLoaded extends HomeStates {
  final List<JobPost> allPosts;
  final List<JobPost> newPosts;

  JobMorePostsLoaded({
    required this.allPosts,
    required this.newPosts,
  });

  @override
  List<Object?> get props => [allPosts, newPosts];
}

class HomeMaxFeedsReached extends HomeStates {
  final List allFeeds;

  HomeMaxFeedsReached({required this.allFeeds});

  @override
  List<Object?> get props => [allFeeds];
}

class JobMaxPostsReached extends HomeStates {
  final List<JobPost> allPosts;

  JobMaxPostsReached({required this.allPosts});

  @override
  List<Object?> get props => [allPosts];
}

class HomeMoreFeedsError extends HomeStates {
  final String message;
  final List currentFeeds;

  HomeMoreFeedsError({
    required this.message,
    required this.currentFeeds,
  });

  @override
  List<Object?> get props => [message, currentFeeds];
}

class JobMorePostsError extends HomeStates {
  final String message;
  final List<JobPost> currentPosts;

  JobMorePostsError({
    required this.message,
    required this.currentPosts,
  });

  @override
  List<Object?> get props => [message, currentPosts];
}