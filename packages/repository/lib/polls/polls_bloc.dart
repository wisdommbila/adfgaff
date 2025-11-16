import 'package:api/api.dart';
import 'package:api/models/polls/polls_list.dart';
import 'package:bloc/bloc.dart';
import 'package:repository/polls/polls_events.dart';
import 'package:repository/polls/polls_states.dart';

class PollsBloc extends Bloc<PollsEvents, PollsState> {
  final PollsCalls pollCalls;

  PollsBloc({required this.pollCalls}) : super(InitialPollState()) {
    on<CreatePoll>((event, emit) async {
      emit(CreatingPollState());
      try {
        final PollResponse poll =
        await pollCalls.createPoll(event.token, event.info);
        emit(PollsCreatedState(poll: poll));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(PollsErrorState(message: e.message, status: e.status));
        }
      }
    });

    on<FindPolls>((event, emit) async {
      try {
        emit(FindingPollState());
        final PollsList polls =
        await pollCalls.findPolls(event.token, event.description);
        emit(SearchedPollsFetchedState(poll: polls));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(PollsErrorState(message: e.message, status: e.status));
        }
      }
    });

    on<FindUserPolls>((event, emit) async {
      try {
        emit(FindingUserPollState());
        final PollsList polls =
        await pollCalls.findUserPolls(event.token, event.description);
        emit(SearchedUserPollsFetchedState(poll: polls));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(PollsErrorState(message: e.message, status: e.status));
        }
      }
    });

    on<GetUserPromotedPolls>((event, emit) async {
      try {
        emit(FetchingUserPromotedPollState());
        final PollsList polls =
        await pollCalls.getUserPromotedPolls(event.token);
        emit(UserPromotedPollsFetchedState(poll: polls));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(PollsErrorState(message: e.message, status: e.status));
        }
      }
    });

    on<GetPaidPolls>((event, emit) async {
      try {
        emit(FetchingPaidPolls());
        final PollsList polls = await pollCalls.getPaidPolls(event.token);
        emit(PaidPollsFetchedState(polls: polls));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(PollsErrorState(message: e.message, status: e.status));
        }
      }
    });

    on<GetPromotedPolls>((event, emit) async {
      try {
        emit(FetchingPromotedPollsState());
        final PollsList polls = await pollCalls.getPromotedPolls(event.token);
        emit(PromotedPollsFetchedState(polls: polls));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(PollsErrorState(message: e.message, status: e.status));
        }
      }
    });

    on<UpdatePoll>((event, emit) async {
      try {
        emit(UpdatingPollState());
        final PollResponse updatedPoll = await pollCalls.updatePoll(
            event.token, event.updatedData, event.pollId);
        emit(PollUpdatedState(updatedPoll: updatedPoll));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(PollsErrorState(message: e.message, status: e.status));
        }
      }
    });

    on<DeletePoll>((event, emit) async {
      try {
        emit(DeletingPollState());
        final PollResponse deletedPoll =
        await pollCalls.deletePoll(event.token, event.pollId);
        emit(PollDeletedState(message: 'Poll deleted successfully'));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(PollsErrorState(message: e.message, status: e.status));
        }
      }
    });

    on<GetPollUserRead>((event, emit) async {
      try {
        final PollResponse poll =
        await pollCalls.getPollUserRead(event.token, event.pollId);
        emit(PollReadState(poll: poll));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(PollsErrorState(message: e.message, status: e.status));
        }
      }
    });

    on<GetPollsRead>((event, emit) async {
      try {
        final PollResponse poll =
        await pollCalls.getPollsRead(event.token, event.pollId);
        emit(PollReadState(poll: poll));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(PollsErrorState(message: e.message, status: e.status));
        }
      }
    });

    on<VotePoll>((event, emit) async {
      try {
        emit(VotingPollState());
        final PollResponse poll =
        await pollCalls.votePoll(event.token, event.voteData, event.pollId);
        emit(PollVotedState(poll: poll));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(PollsErrorState(message: e.message, status: e.status));
        }
      }
    });

    on<PromotePoll>((event, emit) async {
      try {
        emit(PromotingPollState());
        final PollResponse promotedPoll = await pollCalls.promotePoll(
          event.token,
          event.promotionData,
          event.pollId,
        );
        emit(PollPromotedState(promotedPoll: promotedPoll));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(PollsErrorState(message: e.message, status: e.status));
        }
      }
    });

    on<ClosePoll>(
          (event, emit) async {
        try {
          emit(ClosingPollState());
          final PollResponse closedPoll =
          await pollCalls.closePoll(event.token, event.pollId);
          emit(PollClosedState(closedPoll: closedPoll));
        } catch (e) {
          addError(e);
          if (e is CustomException) {
            emit(PollsErrorState(message: e.message, status: e.status));
          }
        }
      },
    );
  }
}
