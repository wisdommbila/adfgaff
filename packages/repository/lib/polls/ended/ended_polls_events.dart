import 'package:equatable/equatable.dart';

class EndedPollsEvents extends Equatable {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class GetEndedPolls extends EndedPollsEvents {
  final String token;
  GetEndedPolls({required this.token});
  @override
  // TODO: implement props
  List<Object?> get props => [token];
}
