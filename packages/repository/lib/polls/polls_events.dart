import 'package:equatable/equatable.dart';

class PollsEvents extends Equatable {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class CreatePoll extends PollsEvents {
  final String token;
  final Map<String, dynamic> info;
  CreatePoll({required this.token, required this.info});
  @override
  // TODO: implement props
  List<Object?> get props => [info, token];
}

class FindPolls extends PollsEvents {
  final String token;
  final String description;

  FindPolls({
    required this.token,
    required this.description,
  });

  @override
  List<Object?> get props => [token, description];
}

class FindUserPolls extends PollsEvents {
  final String token;
  final String description;

  FindUserPolls({
    required this.token,
    required this.description,
  });

  @override
  List<Object?> get props => [token, description];
}

class GetUserPromotedPolls extends PollsEvents {
  final String token;

  GetUserPromotedPolls({required this.token});

  @override
  List<Object?> get props => [token];
}

class GetPaidPolls extends PollsEvents {
  final String token;

  GetPaidPolls({required this.token});

  @override
  List<Object?> get props => [token];
}

class GetPromotedPolls extends PollsEvents {
  final String token;

  GetPromotedPolls({required this.token});

  @override
  List<Object?> get props => [token];
}

class UpdatePoll extends PollsEvents {
  final String token;
  final String pollId;
  final Map<String, dynamic> updatedData;

  UpdatePoll({
    required this.token,
    required this.pollId,
    required this.updatedData,
  });

  @override
  List<Object?> get props => [token, pollId, updatedData];
}

class DeletePoll extends PollsEvents {
  final String token;
  final String pollId;

  DeletePoll({
    required this.token,
    required this.pollId,
  });

  @override
  List<Object?> get props => [token, pollId];
}

class GetPollUserRead extends PollsEvents {
  final String token;
  final String pollId;

  GetPollUserRead({
    required this.token,
    required this.pollId,
  });

  @override
  List<Object?> get props => [token, pollId];
}

class GetPollsRead extends PollsEvents {
  final String token;
  final String pollId;

  GetPollsRead({
    required this.token,
    required this.pollId,
  });

  @override
  List<Object?> get props => [token, pollId];
}

class VotePoll extends PollsEvents {
  final String token;
  final String pollId;
  final Map<String, dynamic> voteData;

  VotePoll({
    required this.token,
    required this.pollId,
    required this.voteData,
  });

  @override
  List<Object?> get props => [token, pollId, voteData];
}

class PromotePoll extends PollsEvents {
  final String token;
  final String pollId;
  final Map<String, dynamic> promotionData;

  PromotePoll({
    required this.token,
    required this.pollId,
    required this.promotionData,
  });

  @override
  List<Object?> get props => [token, pollId, promotionData];
}

class ClosePoll extends PollsEvents {
  final String token;
  final String pollId;

  ClosePoll({
    required this.token,
    required this.pollId,
  });

  @override
  List<Object?> get props => [token, pollId];
}
