import 'dart:developer';

import 'package:api/api.dart';
import 'package:bloc/bloc.dart';
import 'package:repository/home/home.dart';
import 'package:repository/home/post/post_event.dart';
import 'package:repository/home/post/post_states.dart';

class PostBloc extends Bloc<PostEvents, PostStates> {
  final HomeApi homeApi;

  PostBloc({required this.homeApi}) : super(PostInitial()) {

    // Add handler for CreatePostWithProgress
    on<CreatePostWithProgress>((event, emit) async {
      emit(PostLoading());
      try {
        final post = await homeApi.createPostWithProgress(
          event.token,
          event.data,
          onProgress: event.onProgress,
        );
        emit(PostCreatedState(post: post));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(
            PostFailure(
              message: e.message,
              status: e.status,
            ),
          );
        } else {
          rethrow;
        }
      }
    });

    // Keep existing CreatePost handler for backward compatibility
    on<CreatePost>((event, emit) async {
      emit(PostLoading());
      try {
        final post = await homeApi.createPost(
          event.token,
          event.data,
        );
        emit(PostCreatedState(post: post));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(
            PostFailure(
              message: e.message,
              status: e.status,
            ),
          );
        } else {
          rethrow;
        }
      }
    });

    on<EditPost>((event, emit) async {
      emit(PostLoading());
      try {
        final post = await homeApi.editPost(
          event.token,
          event.postId,
          event.data,
        );
        emit(PostCreatedState(post: post));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(
            PostFailure(
              message: e.message,
              status: e.status,
            ),
          );
        } else {
          rethrow;
        }
      }
    });

    on<DeletePost>((event, emit) async {
      emit(PostLoading());
      try {
        final post = await homeApi.deletePost(
          event.token,
          event.postId,
        );
        log("DeletePost Bloc: $post");
        emit(PostRequestCompleted(
          message: post.message,
          status: post.status,
        ));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(
            PostFailure(
              message: e.message,
              status: e.status,
            ),
          );
        } else {
          rethrow;
        }
      }
    });

    on<ReportPost>((event, emit) async {
      emit(PostLoading());
      try {
        final post = await homeApi.reportPost(
          event.token,
          event.data,
        );
        emit(PostCreatedState(post: post));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(
            PostFailure(
              message: e.message,
              status: e.status,
            ),
          );
        } else {
          rethrow;
        }
      }
    });

    on<SavePost>((event, emit) async {
      emit(PostLoading());
      try {
        final post = await homeApi.savePost(
          event.token,
          event.postId,
        );
        emit(PostCreatedState(post: post));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(
            PostFailure(
              message: e.message,
              status: e.status,
            ),
          );
        } else {
          rethrow;
        }
      }
    });

    on<PromotePost>((event, emit) async {
      emit(PostLoading());
      try {
        final post = await homeApi.promotePost(
          event.token,
          event.data,
        );
        emit(PostRequestCompleted(
          message: post['message'],
          status: post['status'],
          data: post['data'],
        ));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(
            PostFailure(
              message: e.message,
              status: e.status,
            ),
          );
        } else {
          rethrow;
        }
      }
    });

    on<CreateRePost>((event, emit) async {
      emit(PostLoading());
      try {
        final post = await homeApi.createRePost(
          event.token,
          event.postId,
          event.data,
        );
        emit(PostCreatedState(post: post));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(
            PostFailure(
              message: e.message,
              status: e.status,
            ),
          );
        } else {
          rethrow;
        }
      }
    });

    on<GetUserPosts>((event, emit) async {
      emit(PostLoading());
      try {
        final posts = await homeApi.getUserPosts(event.token, event.filter);
        print('***Fetched user posts: ${posts.length}');
        emit(PostsFetched(posts: posts));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(
            PostFailure(
              message: e.message,
              status: e.status,
            ),
          );
        } else {
          rethrow;
        }
      }
    });

    on<FetchHomeFeeds>((event, emit) async {
      try {
        if (!event.isAutoRefresh) {
          emit(PostLoading());
        }

        final data = await homeApi.getHomeFeeds(event.token);
        final posts = (data).map((json) => PostModel.fromJson(json)).toList();

        emit(PostsFetched(posts: posts));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(
            PostFailure(
              message: e.message,
              status: e.status,
            ),
          );
        } else {
          rethrow;
        }
      }
    });

    on<GetAUserPosts>((event, emit) async {
      emit(PostLoading());
      try {
        final posts = await homeApi.getAUserPosts(
            event.token, event.profileId, event.filter);
        emit(PostsFetched(posts: posts));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(
            PostFailure(
              message: e.message,
              status: e.status,
            ),
          );
        } else {
          rethrow;
        }
      }
    });

    on<ApplyToJob>((event, emit) async {
      emit(PostLoading());
      try {
        final job = await homeApi.applyToJob(event.token, event.jobId);
        emit(PostRequestCompleted(message: job, status: true));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(
            PostFailure(
              message: e.message,
              status: e.status,
            ),
          );
        } else {
          rethrow;
        }
      }
    });
  }
}