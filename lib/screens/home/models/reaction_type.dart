import 'package:api/models/user/profile_info.dart';
import 'package:twogeda/screens/home/widget/post_engagement_widget.dart';

class ReactionType {
  final int id;
  final String label;
  final String emoji;

  ReactionType({required this.id, required this.label, required this.emoji});
}

final List<ReactionType> reactionTypes = [
  ReactionType(id: 1, emoji: '🤝', label: 'Cheers'),
  ReactionType(id: 2, emoji: '👎', label: 'Dislike'),
  ReactionType(id: 3, emoji: '❤️', label: 'Love'),
  ReactionType(id: 4, emoji: '😢', label: 'Sad'),
  ReactionType(id: 5, emoji: '😡', label: 'Angry'),
];

String getReactionText(List<ProfileInfo> reactions, int currentUserId) {
  if (reactions.isEmpty) return ""; // No reactions yet

  ProfileInfo? currentUserReaction;
  try {
    currentUserReaction = reactions.firstWhere(
      (reaction) => reaction.id == currentUserId,
    );
  } catch (e) {
    currentUserReaction = null;
  }

  if (currentUserReaction != null) {
    final othersCount = reactions.length - 1;

    if (othersCount == 0) {
      // Only the current user reacted
      return "${getReactionIcon(currentUserReaction.reactionType!)} You";
    } else {
      // Current user and others reacted
      return "${getReactionIcon(currentUserReaction.reactionType!)} You and $othersCount others";
    }
  } else {
    // Current user has not reacted, show the first reaction's details
    final firstReaction = reactions.first;
    final remainingCount = reactions.length - 1;

    return "${getReactionIcon(firstReaction.reactionType!)} ${firstReaction.username}${remainingCount > 0 ? " and $remainingCount others" : ""}";
  }
}
