import 'package:api/api.dart';
import 'package:api/models/polls/polls_list.dart';
import 'package:bloc/bloc.dart';
import 'package:repository/polls/ended/ended_polls_events.dart';
import 'package:repository/polls/ended/ended_polls_states.dart';

class EndedPollsBloc extends Bloc<EndedPollsEvents, EndedPollsStates> {
  final PollsCalls pollCalls;

  EndedPollsBloc({required this.pollCalls}) : super(FetchingEndedPolls()) {
    on<GetEndedPolls>((event, emit) async {
      try {
        emit(FetchingEndedPolls());
        final PollsList polls = await pollCalls.getEndedPolls(event.token);
        emit(EndedPollsFetchedState(poll: polls));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(EndedPollsErrorState(message: e.message, status: e.status));
        } else {
          rethrow;
        }
      }
    });
  }
}
