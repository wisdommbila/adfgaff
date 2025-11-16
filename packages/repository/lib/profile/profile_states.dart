import 'package:api/api.dart';
import 'package:api/models/user/referral_model.dart';
import 'package:api/models/user/users.dart';
import 'package:equatable/equatable.dart';

abstract class ProfileState extends Equatable {
  const ProfileState();

  @override
  List<Object?> get props => [];
}

class LoadingProfileState extends ProfileState {}

class ProfileRetrievedState extends ProfileState {
  final UserProfile user;
  final Referral? referral;

  const ProfileRetrievedState({required this.user, this.referral});
}

class ProfileLoadedState extends ProfileState {
  final Referral referral;
  const ProfileLoadedState({required this.referral});

  @override
  List<Object?> get props => [referral];
}

class ProfileVerifiedState extends ProfileState {
  final VerificationResponse response;
  const ProfileVerifiedState({required this.response});

  @override
  List<Object?> get props => [response];
}

class ProfilesRetrievedState extends ProfileState {
  final Users users;
  const ProfilesRetrievedState({required this.users});

  @override
  List<Object?> get props => [users];
}

class ProfileUpdatedState extends ProfileState {
  final UserProfile user;
  final String? referralCode;
  const ProfileUpdatedState({required this.user, this.referralCode});

  @override
  List<Object?> get props => [user];
}

class ProfileLoadingState extends ProfileState {
  final String message;
  const ProfileLoadingState({required this.message});

  @override
  List<Object?> get props => [message];
}

class ProfileRequestCompletedState extends ProfileState {
  final String message;
  final bool status;
  const ProfileRequestCompletedState(
      {required this.status, required this.message});

  @override
  List<Object?> get props => [message, status];
}

class ProfileErrorState extends ProfileState {
  final String message;
  const ProfileErrorState({required this.message});

  @override
  List<Object?> get props => [message];
}

class ReferralCodeGeneratedState extends ProfileState {
  final Referral referralCode;
  const ReferralCodeGeneratedState({required this.referralCode});

  @override
  List<Object?> get props => [referralCode];
}
