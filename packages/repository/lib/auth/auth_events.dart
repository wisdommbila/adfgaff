import 'package:equatable/equatable.dart';

class AuthEvent extends Equatable {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class LoginEvent extends AuthEvent {
  final Map<String, dynamic> info;

  LoginEvent({required this.info});

  @override
  // TODO: implement props
  List<Object?> get props => [info];
}

class RegisterEvent extends AuthEvent {
  final Map<String, dynamic> info;

  RegisterEvent({required this.info});

  @override
  // TODO: implement props
  List<Object?> get props => [info];
}

class ForgotPassword extends AuthEvent {
  final Map<String, dynamic> info;
  ForgotPassword({required this.info});
  @override
  // TODO: implement props
  List<Object?> get props => [info];
}

class ChangePassword extends AuthEvent {
  final String token;
  final Map<String, dynamic> info;
  ChangePassword({ required this.token, required this.info});
  @override
  // TODO: implement props
  List<Object?> get props => [info, token];
}

class DeleteAccount extends AuthEvent {
  final String token;
  DeleteAccount({required this.token});
  @override
  // TODO: implement props
  List<Object?> get props => [token];
}

class ResendOtp extends AuthEvent {
  final String verificationType;
  final String token;
  ResendOtp({required this.verificationType, required this.token});
  @override
  // TODO: implement props
  List<Object?> get props => [verificationType, token];
}

class ResetPassword extends AuthEvent {
  final Map<String, dynamic> info;
  ResetPassword({required this.info});
  @override
  // TODO: implement props
  List<Object?> get props => [info];
}

class VerifyAccount extends AuthEvent {
  final Map<String, dynamic> info;
  VerifyAccount({required this.info});
  @override
  // TODO: implement props
  List<Object?> get props => [info];
}

