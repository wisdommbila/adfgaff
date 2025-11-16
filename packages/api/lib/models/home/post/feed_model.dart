class FeedModel {
  final bool status;
  final int count;
  final String? next;
  final String? previous;
  final Results results;

  FeedModel({
    required this.status,
    required this.count,
    this.next,
    this.previous,
    required this.results,
  });

  factory FeedModel.fromJson(Map<String, dynamic> json) => FeedModel(
        status: json['status'],
        count: json['count'],
        next: json['next'],
        previous: json['previous'],
        results: Results.fromJson(json['results']),
      );
}

class Results {
  final List<Post> posts;

  Results({required this.posts});

  factory Results.fromJson(Map<String, dynamic> json) => Results(
        posts: List<Post>.from(json['posts'].map((x) => Post.fromJson(x))),
      );
}

class Post {
  final int id;
  final User user;
  final String textContent;
  final List<FileModel> files;
  final List<Hashtag> hashtags;
  final List<UserReaction> userReactions;
  final Reaction reaction;
  final bool isBusinessPost;
  final bool isPersonalPost;
  final bool isRepost;
  final bool isJobPost;
  final bool isProductPost;
  final String postUrl;
  final String createdAt;
  final int totalCommentCount;

  Post({
    required this.id,
    required this.user,
    required this.textContent,
    required this.files,
    required this.hashtags,
    required this.userReactions,
    required this.reaction,
    required this.isBusinessPost,
    required this.isPersonalPost,
    required this.isRepost,
    required this.isJobPost,
    required this.isProductPost,
    required this.postUrl,
    required this.createdAt,
    required this.totalCommentCount,
  });

  factory Post.fromJson(Map<String, dynamic> json) => Post(
        id: json['id'],
        user: User.fromJson(json['user']),
        textContent: json['text_content'],
        files: List<FileModel>.from(
            json['files'].map((x) => FileModel.fromJson(x))),
        hashtags: List<Hashtag>.from(
            json['hashtags'].map((x) => Hashtag.fromJson(x))),
        userReactions: List<UserReaction>.from(
            json['user_reactions'].map((x) => UserReaction.fromJson(x))),
        reaction: Reaction.fromJson(json['reaction']),
        isBusinessPost: json['is_business_post'],
        isPersonalPost: json['is_personal_post'],
        isRepost: json['is_repost'],
        isJobPost: json['is_job_post'],
        isProductPost: json['is_product_post'],
        postUrl: json['post_url'],
        createdAt: json['created_at'],
        totalCommentCount: json['total_comment_count'],
      );
}

class User {
  final int id;
  final String? firstName;
  final String? lastName;
  final String username;
  final String email;
  final String? profileImage;
  final String? occupation;
  final Location? location;

  User({
    required this.id,
    this.firstName,
    this.lastName,
    required this.username,
    required this.email,
    this.profileImage,
    this.occupation,
    this.location,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
        id: json['id'],
        firstName: json['first_name'],
        lastName: json['last_name'],
        username: json['username'],
        email: json['email'],
        profileImage: json['profile_image'],
        occupation: json['occupation'],
        location: json['location'] != null
            ? Location.fromJson(json['location'])
            : null,
      );
}

class Location {
  final String country;
  final String? state;
  final String? city;

  Location({required this.country, this.state, this.city});

  factory Location.fromJson(Map<String, dynamic> json) => Location(
        country: json['country'],
        state: json['state'],
        city: json['city'],
      );
}

class FileModel {
  final int postId;
  final int fileId;
  final String file;
  final String fileType;
  final String? fileFormatType;

  FileModel({
    required this.postId,
    required this.fileId,
    required this.file,
    required this.fileType,
    this.fileFormatType,
  });

  factory FileModel.fromJson(Map<String, dynamic> json) => FileModel(
        postId: json['post_id'],
        fileId: json['file_id'],
        file: json['file'],
        fileType: json['file_type'],
        fileFormatType: json['file_format_type'],
      );
}

class Hashtag {
  final String name;

  Hashtag({required this.name});

  factory Hashtag.fromJson(Map<String, dynamic> json) => Hashtag(
        name: json['name'],
      );
}

class UserReaction {
  final int id;
  final String username;
  final String? firstName;
  final String? lastName;
  final String? profileImage;
  final int reactionType;

  UserReaction({
    required this.id,
    required this.username,
    this.firstName,
    this.lastName,
    this.profileImage,
    required this.reactionType,
  });

  factory UserReaction.fromJson(Map<String, dynamic> json) => UserReaction(
        id: json['id'],
        username: json['username'],
        firstName: json['first_name'],
        lastName: json['last_name'],
        profileImage: json['profile_image'],
        reactionType: json['reaction_type'],
      );
}

class Reaction {
  final int likeCount;
  final int dislikeCount;
  final int loveCount;
  final int sadCount;
  final int angryCount;

  Reaction({
    required this.likeCount,
    required this.dislikeCount,
    required this.loveCount,
    required this.sadCount,
    required this.angryCount,
  });

  factory Reaction.fromJson(Map<String, dynamic> json) => Reaction(
        likeCount: json['like_count'],
        dislikeCount: json['dislike_count'],
        loveCount: json['love_count'],
        sadCount: json['sad_count'],
        angryCount: json['angry_count'],
      );
}
