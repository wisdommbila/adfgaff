import 'package:equatable/equatable.dart';
import 'package:image_picker/image_picker.dart';
import 'package:repository/repository.dart';

class TicketEvents extends Equatable {
  @override
  List<Object?> get props => [];
}

class GetAllEvents extends TicketEvents {
  final String token;
  GetAllEvents({required this.token});

  @override
  List<Object?> get props => [];
}

class CreateEvent extends TicketEvents {
  final String token;
  final Map<String, dynamic> data;
  final XFile? image;

  CreateEvent({
    required this.token,
    required this.data,
    this.image,
  });

  @override
  List<Object?> get props => [token, data, image];
}

class UpdateEvent extends TicketEvents {
  final String token;
  final String ticketId;
  final Map<String, dynamic> data;
  final XFile? image;

  UpdateEvent({
    required this.token,
    required this.ticketId,
    required this.data,
    this.image,
  });

  @override
  List<Object?> get props => [token, data, ticketId, image];
}

class RequestWithdrawal extends TicketEvents {
  final String token;
  final Map<String, dynamic> data;
  RequestWithdrawal({required this.token, required this.data});
  @override
  List<Object?> get props => [token, data];
}

class GetMyEvents extends TicketEvents {
  final String token;
  GetMyEvents({required this.token});

  @override
  List<Object?> get props => [token];
}