import 'package:api/api_calls/tickets.dart';
import 'package:bloc/bloc.dart';
import 'package:api/api.dart';
import 'package:repository/tickets/ticket_events.dart';
import 'package:repository/tickets/ticket_state.dart';

class TicketBloc extends Bloc<TicketEvents, TicketState> {
  final TicketApi ticketApi;
  TicketBloc({required this.ticketApi}) : super(TicketLoadingState()) {
    on<GetAllEvents>((event, emit) async {
      emit(TicketLoadingState());
      try {
        final allEvents = await ticketApi.getEvents(event.token);
        emit(AllEventsFetchedState(
          tickets: allEvents.data,
          categories: allEvents.categories,
        ));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(TicketFailureState(message: e.message, status: e.status));
        }
      }
    });

    on<GetMyEvents>((event, emit) async {
      emit(TicketLoadingState());
      try {
        final myEvents = await ticketApi.getMyEvents(event.token);
        emit(MyEventsFetchedState(myEvents: myEvents));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(TicketFailureState(message: e.message, status: e.status));
        }
      }
    });

    on<CreateEvent>((event, emit) async {
      emit(TicketLoadingState());
      try {
        final result = await ticketApi.createEventWithImage(
          event.token,
          event.data,
          event.image,
        );
        emit(EventRequestDoneState(event: result));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(TicketFailureState(message: e.message, status: e.status));
        }
      }
    });

    on<UpdateEvent>((event, emit) async {
      emit(TicketLoadingState());
      try {
        final result = await ticketApi.updateEventWithImage(
          event.token,
          event.ticketId,
          event.data,
          event.image,
        );
        emit(EventRequestDoneState(event: result));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(TicketFailureState(message: e.message, status: e.status));
        }
      }
    });

    on<RequestWithdrawal>((event, emit) async {
      emit(TicketLoadingState());
      try {
        final result = await ticketApi.requestWithdrawal(event.token, event.data);
        emit(RequestWithdrawalState(withdrawalResponse: result));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(TicketFailureState(message: e.message, status: e.status));
        }
      }
    });
  }
}