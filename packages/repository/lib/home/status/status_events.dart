import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';

class StatusEvents extends Equatable {
  @override
  List<Object?> get props => [];
}

class GetUsersStatus extends StatusEvents {
  final String token;
  GetUsersStatus({required this.token});

  @override
  List<Object?> get props => [token];
}

class FetchStatuses extends StatusEvents {
  final String token;
  FetchStatuses({required this.token});

  @override
  List<Object?> get props => [token];
}

class CreateStatus extends StatusEvents {
  final String token;
  final FormData data;
  CreateStatus({required this.token, required this.data});

  @override
  List<Object?> get props => [token, data];
}

class DeleteStatus extends StatusEvents {
  final String token;
  final String statusId;
  DeleteStatus({required this.token, required this.statusId});

  @override
  // TODO: implement props
  List<Object?> get props => [token, statusId];
}
