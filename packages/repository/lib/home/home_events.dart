import 'package:equatable/equatable.dart';

class HomeEvents extends Equatable {
  @override
  List<Object?> get props => [];
}

// Updated existing events with pagination parameters
class GetHomeFeeds extends HomeEvents {
  final String token;
  final String? filter;
  final int page;
  final int pageSize;

  GetHomeFeeds({
    required this.token,
    this.filter,
    this.page = 1,
    this.pageSize = 10,
  });

  @override
  List<Object?> get props => [token, filter, page, pageSize];
}

class GetJobPosts extends HomeEvents {
  final String token;
  final String? filter;
  final int page;
  final int pageSize;

  GetJobPosts({
    required this.token,
    this.filter,
    this.page = 1,
    this.pageSize = 10,
  });

  @override
  List<Object?> get props => [token, filter, page, pageSize];
}

// New events for pagination/lazy loading
class LoadMoreHomeFeeds extends HomeEvents {
  final String token;
  final String? filter;
  final int page;
  final int pageSize;

  LoadMoreHomeFeeds({
    required this.token,
    this.filter,
    required this.page,
    this.pageSize = 10,
  });

  @override
  List<Object?> get props => [token, filter, page, pageSize];
}

class LoadMoreJobPosts extends HomeEvents {
  final String token;
  final String? filter;
  final int page;
  final int pageSize;

  LoadMoreJobPosts({
    required this.token,
    this.filter,
    required this.page,
    this.pageSize = 10,
  });

  @override
  List<Object?> get props => [token, filter, page, pageSize];
}

// Existing UpdateToken event remains the same
class UpdateToken extends HomeEvents {
  final String token;
  final Map<String, dynamic> data;

  UpdateToken({required this.token, required this.data});

  @override
  List<Object?> get props => [token, data];
}