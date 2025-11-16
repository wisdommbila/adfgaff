import 'package:equatable/equatable.dart';

class ActivePollsEvents extends Equatable {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class GetActivePolls extends ActivePollsEvents {
  final String token;
  GetActivePolls({required this.token});
  @override
  // TODO: implement props
  List<Object?> get props => [token];
}
