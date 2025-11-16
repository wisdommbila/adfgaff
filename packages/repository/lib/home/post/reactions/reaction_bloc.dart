import 'package:api/api.dart';
import 'package:bloc/bloc.dart';

import 'reaction_events.dart';
import 'reaction_states.dart';

class ReactionBloc extends Bloc<ReactionEvents, ReactionStates> {
  final HomeApi homeApi;
  ReactionBloc({required this.homeApi}) : super(ReactionInitial()) {
    on<GetPostReactions>((event, emit) async {
      emit(ReactionLoading());
      try {
        final reactions =
            await homeApi.getTotalReaction(event.token, event.postId);
        emit(ReactionsFetched(reactions: reactions));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(
            ReactionFailure(
              message: e.message,
              status: e.status,
            ),
          );
        }
      }
    });
    on<AddReaction>((event, emit) async {
      emit(ReactionLoading());
      try {
        final reaction = await homeApi.addReaction(
          event.token,
          event.postId,
          event.data,
        );
        emit(
          ReactionAdded(
            message: reaction.message,
            status: reaction.status,
          ),
        );
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(
            ReactionFailure(
              message: e.message,
              status: e.status,
            ),
          );
        }
      }
    });
    on<RemoveReaction>((event, emit) async {
      emit(ReactionLoading());
      try {
        final reaction = await homeApi.removeReaction(
          event.token,
          event.postId,
          event.data,
        );
        emit(
          ReactionAdded(
            message: reaction.message,
            status: reaction.status,
          ),
        );
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(
            ReactionFailure(
              message: e.message,
              status: e.status,
            ),
          );
        }
      }
    });
  }
}
