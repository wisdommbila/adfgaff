
import 'package:api/api.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:twogeda/core/utils/user_utils.dart';


class PollProvider extends ChangeNotifier {
  Map<int, PollModel> pollVotes = {};

  void saveAllPolls(List<Polls> polls) {
    for (var poll in polls) {
      pollVotes[poll.id] = PollModel(
        totalVotesCount: poll.totalVotes,
        pollOptions: poll.options,
        totalViews: poll.views,
      );
    }
    notifyListeners();
  }

  void updatePollVote(int pollId, int pollOptionId) {
    PollModel? poll = pollVotes[pollId];
    if (poll != null) {
      poll.totalVotesCount += 1;
      PollOption? pollOption = poll.pollOptions
          .firstWhereOrNull((option) => option.id == pollOptionId);
      getLoggedInUserInfo().then((user) {
        if (pollOption != null) {
          pollOption.votes += 1;
          pollOption.voters!.add(user);
        }
      });
    }
    notifyListeners();
  }
}

class PollModel {
  int totalVotesCount = 0;
  int totalViews = 0;
  List<PollOption> pollOptions = [];

  PollModel(
      {required this.totalVotesCount,
      required this.totalViews,
      required this.pollOptions});
}
