import 'package:equatable/equatable.dart';

abstract class PhoneEvent extends Equatable {}

class GetUserPhonesEvent extends PhoneEvent {
  final String token;

  GetUserPhonesEvent(this.token);

  @override
  List<Object?> get props => [token];
}

class AddUserPhoneEvent extends PhoneEvent {
  final String token;
  final Map<String, dynamic> data;

  AddUserPhoneEvent(this.token, this.data);

  @override
  List<Object?> get props => [token, data];
}

class ReadUserPhoneEvent extends PhoneEvent {
  final String token;
  final int phoneId;

  ReadUserPhoneEvent(this.token, this.phoneId);

  @override
  List<Object?> get props => [token, phoneId];
}

class UpdateUserPhoneEvent extends PhoneEvent {
  final String token;
  final int phoneId;
  final Map<String, dynamic> data;

  UpdateUserPhoneEvent(this.token, this.phoneId, this.data);

  @override
  List<Object?> get props => [token, phoneId, data];
}

class DeleteUserPhoneEvent extends PhoneEvent {
  final String token;
  final int phoneId;

  DeleteUserPhoneEvent(this.token, this.phoneId);

  @override
  List<Object?> get props => [token, phoneId];
}
