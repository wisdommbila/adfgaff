import 'package:api/models/tickets/account_overview.dart';
import 'package:api/models/tickets/event.dart';
import 'package:api/models/tickets/event_response.dart';
import 'package:api/models/tickets/my_events.dart';
import 'package:api/models/tickets/ticket_categories.dart';
import 'package:api/models/tickets/ticket_purchase_response.dart';
import 'package:api/models/tickets/tickets.dart';
import 'package:api/models/tickets/withdrawal_response.dart';
import 'package:equatable/equatable.dart';
import 'package:repository/repository.dart';

class TicketState extends Equatable {
  @override
  // TODO: implement props
  List<Object?> get props => [];

}

class TicketInitState extends TicketState {}

class TicketLoadingState extends TicketState {}

class AllEventsFetchedState extends TicketState {
  final Tickets tickets;
  final TicketCategories categories;
  AllEventsFetchedState({required this.tickets, required this.categories,});

  @override
  // TODO: implement props
  List<Object?> get props => [tickets];
}

class EventRequestDoneState extends TicketState{
  final EventResponse event;
  EventRequestDoneState({required this.event});
  @override
  // TODO: implement props
  List<Object?> get props => [event];
}

class RequestWithdrawalState extends TicketState{
  final WithdrawalResponse withdrawalResponse;
  RequestWithdrawalState({required this.withdrawalResponse});
  @override
  // TODO: implement props
  List<Object?> get props => [withdrawalResponse];
}



class TicketPurchaseState extends TicketState {
  final TicketPurchaseResponse ticket;

  TicketPurchaseState({required this.ticket});
  @override
  // TODO: implement props
  List<Object?> get props => [ticket];
}

class FetchedAccountOverview extends TicketState {
  final AccountOverview account;
  FetchedAccountOverview({required this.account});
  @override
  // TODO: implement props
  List<Object?> get props => [account];
}

class SearchedEventsState extends TicketState {
  final List<Event> events;
  SearchedEventsState({required this.events});
  @override
  // TODO: implement props
  List<Object?> get props => [events];
}

class MyEventsFetchedState extends TicketState {
  final MyEvents myEvents;
  MyEventsFetchedState({required this.myEvents});
  @override
  // TODO: implement props
  List<Object?> get props => [myEvents];
}

class TicketFailureState extends TicketState {
  final String message;
  final bool status;

  TicketFailureState({required this.message, required this.status});

  @override
  // TODO: implement props
  List<Object?> get props => [message, status];
}
