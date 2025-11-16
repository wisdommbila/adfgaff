import 'package:api/api.dart';
import 'package:bloc/bloc.dart';
import 'package:repository/home/post/comment/comment_events.dart';
import 'package:repository/home/post/comment/comment_states.dart';

class CommentBloc extends Bloc<CommentEvents, CommentStates> {
  final HomeApi homeApi;
  CommentBloc({required this.homeApi}) : super(CommentInitial()) {
    on<GetPostComments>((event, emit) async {
      emit(CommentLoading());
      try {
        final comments =
            await homeApi.getPostComments(event.token, event.postId);
        emit(CommentFetched(comments: comments));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(
            CommentFailure(
              message: e.message,
              status: e.status,
            ),
          );
        }
      }
    });
    on<AddComment>((event, emit) async {
      emit(CommentLoading());
      try {
        final comment = await homeApi.addComment(
          event.token,
          event.postId,
          event.data,
        );
        emit(
          CommentAdded(
            message: comment.message,
            status: comment.status,
            comment: comment.comment!,
          ),
        );
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(
            CommentFailure(
              message: e.message,
              status: e.status,
            ),
          );
        }
      }
    });
  }
}
