import 'package:api/api.dart';
import 'package:api/models/polls/polls_list.dart';
import 'package:bloc/bloc.dart';
import 'package:repository/polls/active/active_polls_events.dart';
import 'package:repository/polls/active/active_polls_states.dart';

class ActivePollsBloc extends Bloc<ActivePollsEvents, ActivePollsState> {
  final PollsCalls pollCalls;

  ActivePollsBloc({required this.pollCalls}) : super(FetchingActivePollsState()) {
    on<GetActivePolls>((event, emit) async {
      try {
        emit(FetchingActivePollsState());
        final PollsList polls = await pollCalls.getActivePolls(event.token);
        emit(ActivePollsFetchedState(poll: polls));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(ActivePollsErrorState(message: e.message, status: e.status));
        } else {
          rethrow;
        }
      }
    });
  }
}
