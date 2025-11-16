import 'package:api/api.dart';
import 'package:flutter/foundation.dart';

class PostProvider extends ChangeNotifier {
  Map<int, PostEngagementModel> postEngagements = {};

  void addAllPosts(List<PostModel> posts, int userId) {
    for (var post in posts) {
      List<ProfileInfo> reactions = post.userReactions;
      bool reacted = false;
      for (var reaction in reactions) {
        if (reaction.id == userId) {
          reacted = true;
        }
      }
      postEngagements[post.id] = PostEngagementModel(
        totalCommentCount: post.totalCommentCount,
        usersReactions: post.userReactions,
        comments: [],
        totalReactionCount: post.reaction?.totalReactions ?? 0,
        reacted: reacted,
      );
    }
    notifyListeners();
  }

  void reactToPost(int postId, ProfileInfo user, [int? reactionId]) {
    PostEngagementModel? postEngagement = postEngagements[postId];
    if (postEngagement != null) {
      if (postEngagement.reacted) {
        final userInfo = postEngagement.usersReactions
            .firstWhere((reactedUser) => reactedUser.id == user.id);
        userInfo.reactionType = reactionId;
      } else {
        postEngagement.totalReactionCount += 1;
        postEngagement.usersReactions.add(user);
        user.reactionType = reactionId;
      }
      postEngagement.reacted = true;
    }
    notifyListeners();
  }

  void unReactToPost(int postId, int userId) {
    PostEngagementModel? postEngagement = postEngagements[postId];
    if (postEngagement != null) {
      postEngagement.totalReactionCount >= 0
          ? postEngagement.totalReactionCount -= 1
          : 0;
      postEngagement.usersReactions
          .removeWhere((reactedUser) => reactedUser.id == userId);
      postEngagement.reacted = false;
    }
    notifyListeners();
  }

  void addAllComment(int postId, List<Comment> comments) {
    if (!postEngagements.containsKey(postId)) {
      postEngagements[postId] = PostEngagementModel(
        totalCommentCount: comments.length,
        usersReactions: [],
        comments: comments,
        totalReactionCount: 0,
        reacted: false,
      );
    } else {
      // FIXED: Only update comments list, preserve the existing totalCommentCount
      // which may have been already incremented
      postEngagements[postId]!.comments = comments;

      // Only update totalCommentCount if it's not already set or if comments from
      // server show a different count (e.g., someone else added a comment)
      if (postEngagements[postId]!.totalCommentCount == 0) {
        postEngagements[postId]!.totalCommentCount = comments.length;
      }
    }
    notifyListeners();
  }

  void addComment(int postId, Comment comment) {
    PostEngagementModel? postEngagement = postEngagements[postId];
    if (postEngagement != null) {
      // Add comment to the beginning of the list for newest-first ordering
      List<Comment> comments = List<Comment>.from(postEngagement.comments);
      comments.insert(0, comment);

      // Increment the count immediately
      final newCount = postEngagement.totalCommentCount + 1;

      postEngagements[postId] = PostEngagementModel(
        totalCommentCount: newCount,
        usersReactions: postEngagement.usersReactions,
        comments: comments,
        totalReactionCount: postEngagement.totalReactionCount,
        reacted: postEngagement.reacted,
      );

      print('Comment added! New count: $newCount'); // Debug log
    }
    notifyListeners();
  }

  void removeComment(int postId, int commentId) {
    PostEngagementModel? postEngagement = postEngagements[postId];
    if (postEngagement != null) {
      List<Comment> comments = List<Comment>.from(postEngagement.comments);
      comments.removeWhere((comment) => comment.id == commentId);

      postEngagements[postId] = PostEngagementModel(
        totalCommentCount: postEngagement.totalCommentCount > 0
            ? postEngagement.totalCommentCount - 1
            : 0,
        usersReactions: postEngagement.usersReactions,
        comments: comments,
        totalReactionCount: postEngagement.totalReactionCount,
        reacted: postEngagement.reacted,
      );
    }
    notifyListeners();
  }

  void toggleCommentReaction(int postId, int commentId, int reactionId) {
    final postEngagement = postEngagements[postId];
    if (postEngagement == null) {
      if (kDebugMode) {
        print('Error: Post with ID $postId not found.');
      }
      return;
    }

    int? commentIndex;
    for (int i = 0; i < postEngagement.comments.length; i++) {
      if (postEngagement.comments[i].id == commentId) {
        commentIndex = i;
        break;
      }
    }

    if (commentIndex == null) {
      if (kDebugMode) {
        print('Error: Comment with ID $commentId not found in post $postId.');
      }
      return;
    }

    final comment = postEngagement.comments[commentIndex];
    final totalReactions = comment.totalReactions ?? 0;
    comment.totalReactions =
    comment.reacted ? totalReactions - 1 : totalReactions + 1;
    comment.reacted = !comment.reacted;
    comment.reactionType = reactionId;

    final updatedComments = List<Comment>.from(postEngagement.comments);
    updatedComments[commentIndex] = comment;

    postEngagements[postId] = PostEngagementModel(
      comments: updatedComments,
      totalCommentCount: postEngagement.totalCommentCount,
      usersReactions: postEngagement.usersReactions,
      totalReactionCount: postEngagement.totalReactionCount,
      reacted: postEngagement.reacted,
    );
    notifyListeners();
  }
}

class PostEngagementModel {
  int totalCommentCount = 0;
  int totalReactionCount = 0;
  List<ProfileInfo> usersReactions = [];
  List<Comment> comments = [];
  bool reacted = false;

  PostEngagementModel({
    required this.totalCommentCount,
    required this.usersReactions,
    required this.comments,
    required this.totalReactionCount,
    required this.reacted,
  });
}