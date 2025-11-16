import 'package:equatable/equatable.dart';

abstract class ConnectEvent extends Equatable {
  const ConnectEvent();
}

class FetchNearbyBusinesses extends ConnectEvent {
  final String token;
  const FetchNearbyBusinesses({required this.token});
  @override
  List<Object?> get props => [token];
}

class FetchNearbyBusinessRead extends ConnectEvent {
  final int businessId;
  final String token;
  const FetchNearbyBusinessRead({required this.businessId, required this.token});

  @override
  List<Object?> get props => [businessId, token];
}

class FetchNearbyUsers extends ConnectEvent {
  final String token;
  const FetchNearbyUsers({required this.token});
  @override
  List<Object?> get props => [token];
}

class FetchNearbyUserRead extends ConnectEvent {
  final int userId;
  final String token;
  const FetchNearbyUserRead({required this.userId, required this.token});

  @override
  List<Object?> get props => [userId, token];
}
