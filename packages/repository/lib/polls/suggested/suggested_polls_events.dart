import 'package:equatable/equatable.dart';

class SuggestedPollsEvents extends Equatable {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class GetSuggestedPolls extends SuggestedPollsEvents {
  final String token;

  GetSuggestedPolls({required this.token});

  @override
  List<Object?> get props => [token];
}
