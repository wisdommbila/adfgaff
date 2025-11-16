import 'status.dart';
import 'user_status_model.dart';

// class UserStory {
//   final UserStatusModel user;
//   final List<Status> statuses;

//   UserStory({required this.user, required this.statuses});
// }

class UserStory {
  final int userId;
  final String username;
  final String? profilePicture;
  final List<Status> statuses;

  UserStory({
    required this.userId,
    required this.username,
    this.profilePicture,
    required this.statuses,
  });
}
