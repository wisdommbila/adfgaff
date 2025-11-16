import 'package:api/api.dart';
import 'package:api/models/polls/polls_list.dart';
import 'package:bloc/bloc.dart';
import 'package:repository/polls/suggested/suggested_polls_events.dart';
import 'package:repository/polls/suggested/suggested_polls_states.dart';

class SuggestedPollsBloc
    extends Bloc<SuggestedPollsEvents, SuggestedPollsState> {
  final PollsCalls pollCalls;

  SuggestedPollsBloc({required this.pollCalls})
      : super(FetchingSuggestedPollsState()) {
    on<GetSuggestedPolls>(
      (event, emit) async {
        emit(FetchingSuggestedPollsState());
        try {
          final PollsList polls =
              await pollCalls.getSuggestedPolls(event.token);
          emit(SuggestedPollsFetchedState(polls: polls));
        } catch (e) {
          addError(e);
          if (e is CustomException) {
            emit(
                SuggestedPollsErrorState(message: e.message, status: e.status));
          } else {
            rethrow;
          }
        }
      },
    );
  }
}
