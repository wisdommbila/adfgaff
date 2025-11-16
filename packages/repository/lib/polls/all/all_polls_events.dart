import 'package:equatable/equatable.dart';

class AllPollsEvents extends Equatable {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class GetAllPolls extends AllPollsEvents {
  final String token;
  final bool isUserPolls;
  GetAllPolls({required this.token, this.isUserPolls = false,});
  @override
  // TODO: implement props
  List<Object?> get props => [token, false];
}
