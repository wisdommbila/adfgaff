import 'package:api/api_calls/tickets.dart';
import 'package:api/exceptions/custom_exception.dart';
import 'package:bloc/bloc.dart';
import 'package:repository/repository.dart';

class TicketCubit extends Cubit<TicketState> {
  TicketCubit() : super(TicketInitState());
  static final TicketApi ticketApi = TicketApi();
  void promoteEvent({
    required String eventId,
    required String token,
    required Map<String, dynamic> data,
  }) async {
    try {
      final event = await ticketApi.promoteEvent(eventId, token, data);
      emit(EventRequestDoneState(event: event));
    } catch (e) {
      addError(e);
      if (e is CustomException) {
        emit(TicketFailureState(message: e.message, status: e.status));
      }
    }
  }

  void buyEvent({
    required String eventId,
    required String token,
    required Map<String, dynamic> data,
  }) async {
    try {
      emit(TicketInitState());
      final ticket = await ticketApi.buyEvent(token, eventId, data);
      emit(TicketPurchaseState(ticket: ticket));
    } catch (e) {
      addError(e);
      if (e is CustomException) {
        emit(TicketFailureState(message: e.message, status: e.status));
      }
    }
  }

  void getAccountOverview({required String token}) async {
    try {
      emit(TicketLoadingState());
      final account = await ticketApi.getAccountOverview(token);
      emit(FetchedAccountOverview(account: account));
    } catch (e) {
      addError(e);
      if (e is CustomException) {
        emit(TicketFailureState(message: e.message, status: e.status));
      }
    }
  }

  void findEvent({required String token, required String term}) async {
    try {
      emit(TicketLoadingState());
      final events = await ticketApi.findEvent(token, term);
      emit(SearchedEventsState(events: events));
    } catch (e) {
      addError(e);
      if (e is CustomException) {
        emit(TicketFailureState(message: e.message, status: e.status));
      }
    }
  }
}
