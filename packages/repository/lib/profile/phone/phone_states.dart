import 'package:api/api.dart';
import 'package:equatable/equatable.dart';

abstract class PhoneState extends Equatable {}

class PhoneInitial extends PhoneState {
  @override
  List<Object?> get props => [];
}

class PhoneLoading extends PhoneState {
  @override
  List<Object?> get props => [];
}

class UserPhonesLoadedState extends PhoneState {
  final UserPhoneListResponse phones;

  UserPhonesLoadedState(this.phones);

  @override
  List<Object?> get props => [phones];
}

class UserPhoneAddedState extends PhoneState {
  final UserPhoneResponse phone;

  UserPhoneAddedState(this.phone);

  @override
  List<Object?> get props => [phone];
}

class UserPhoneLoadedState extends PhoneState {
  final UserPhoneResponse phone;

  UserPhoneLoadedState(this.phone);

  @override
  List<Object?> get props => [phone];
}

class UserPhoneUpdatedState extends PhoneState {
  final UserPhoneResponse phone;

  UserPhoneUpdatedState(this.phone);

  @override
  List<Object?> get props => [phone];
}

class UserPhoneDeletedState extends PhoneState {
  @override
  List<Object?> get props => [];
}

class PhoneFailure extends PhoneState {
  final String message;
  final bool status;

  PhoneFailure({required this.message, required this.status});

  @override
  List<Object?> get props => [message, status];
}
