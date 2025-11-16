import 'package:api/models/connect/connect_business.dart';
import 'package:api/models/connect/connect_businesses.dart';
import 'package:api/models/connect/connect_users.dart';
import 'package:api/models/user/user_profile.dart';
import 'package:equatable/equatable.dart';

abstract class ConnectState extends Equatable {
  const ConnectState();

  @override
  List<Object?> get props => [];
}

class ConnectInitial extends ConnectState {}

class FetchingNearbyBusinesses extends ConnectState {}

class NearbyBusinessesFetched extends ConnectState {
  final ConnectBusinesses businesses;

  const NearbyBusinessesFetched(this.businesses);

  @override
  List<Object?> get props => [businesses];
}

class NearbyBusinessReadFetched extends ConnectState {
  final ConnectBusiness business;

  const NearbyBusinessReadFetched(this.business);

  @override
  List<Object?> get props => [business];
}

class FetchingNearbyUsers extends ConnectState {}

class NearbyUsersFetched extends ConnectState {
  final ConnectUsers users;

  const NearbyUsersFetched(this.users);

  @override
  List<Object?> get props => [users];
}

class NearbyUserReadFetched extends ConnectState {
  final UserProfile user;

  const NearbyUserReadFetched(this.user);

  @override
  List<Object?> get props => [user];
}

class ConnectError extends ConnectState {
  final String message;

  const ConnectError(this.message);

  @override
  List<Object?> get props => [message];
}
