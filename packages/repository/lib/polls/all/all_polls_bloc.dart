import 'package:api/api.dart';
import 'package:api/models/polls/polls_list.dart';
import 'package:bloc/bloc.dart';
import 'package:repository/polls/all/all_polls_states.dart';

import 'all_polls_events.dart';

class AllPollsBloc extends Bloc<AllPollsEvents, AllPollsState> {
  final PollsCalls pollCalls;

  AllPollsBloc({required this.pollCalls}) : super(FetchingAllPollsState()) {
    on<GetAllPolls>((event, emit) async {
      try {
        emit(FetchingAllPollsState());
        final PollsList polls = event.isUserPolls ? await pollCalls.getAllUserPolls(event.token) : await pollCalls.getAllPolls(event.token);
        emit(AllPollsFetchedState(poll: polls));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(AllPollsErrorState(message: e.message, status: e.status));
        } else {
          rethrow;
        }
      }
    });
  }
}
