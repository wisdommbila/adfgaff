import 'package:api/api.dart';
import 'package:equatable/equatable.dart';

class AuthState extends Equatable{
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class LoadingAuthState extends AuthState {}

class LoggedInState extends AuthState {
  final Login user;
  LoggedInState({required this.user});
  @override
  // TODO: implement props
  List<Object?> get props => [user];
}

class RegisteredState extends AuthState {
  final Register user;
  RegisteredState({required this.user});
  @override
  // TODO: implement props
  List<Object?> get props => [user];
}

class AuthRequestCompletedState extends AuthState {
  final String message;
  final bool status;
  AuthRequestCompletedState({required this.status, required this.message});
  @override
  // TODO: implement props
  List<Object?> get props => [message, status];
}

class AuthErrorState extends AuthState {
  final String message;
  final bool status;

  AuthErrorState({required this.status, required this.message});

  @override
  // TODO: implement props
  List<Object?> get props => [error];
}

