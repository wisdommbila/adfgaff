class PostMod {
  final int id;
  final UserModel user;
  final String textContent;
  final List<FileModel> files;
  final String? location;
  final List<HashtagModel> hashtags;
  final List<dynamic> taggedUsers;
  final int totalCommentCount;
  final List<ReactionUserModel> userReactions;
  final ReactionCountModel reaction;
  final bool isBusinessPost;
  final bool isPersonalPost;
  final bool? isRepost;
  final bool isJobPost;
  final bool? isProductPost;
  final dynamic jobDetails;
  final String postUrl;
  final dynamic productDetails;
  final PostMod? repost;
  final String createdAt;

  PostMod({
    required this.id,
    required this.user,
    required this.textContent,
    required this.files,
    required this.location,
    required this.hashtags,
    required this.taggedUsers,
    required this.totalCommentCount,
    required this.userReactions,
    required this.reaction,
    required this.isBusinessPost,
    required this.isPersonalPost,
    this.isRepost,
    required this.isJobPost,
    this.isProductPost,
    this.jobDetails,
    required this.postUrl,
    this.productDetails,
    required this.repost,
    required this.createdAt,
  });

  factory PostMod.fromJson(Map<String, dynamic> json) {
    return PostMod(
      id: json['id'],
      user: UserModel.fromJson(json['user']),
      textContent: json['text_content'] ?? '',
      files:
          List<FileModel>.from(json['files'].map((x) => FileModel.fromJson(x))),
      location: json['location'],
      hashtags: List<HashtagModel>.from(
          json['hashtags'].map((x) => HashtagModel.fromJson(x))),
      taggedUsers: json['tagged_users'],
      totalCommentCount: json['total_comment_count'],
      userReactions: List<ReactionUserModel>.from(
          json['user_reactions'].map((x) => ReactionUserModel.fromJson(x))),
      reaction: ReactionCountModel.fromJson(json['reaction']),
      isBusinessPost: json['is_business_post'],
      isPersonalPost: json['is_personal_post'],
      isRepost: json['is_repost'],
      isJobPost: json['is_job_post'],
      isProductPost: json['is_product_post'],
      jobDetails: json['job_details'],
      postUrl: json['post_url'],
      productDetails: json['product_details'],
      repost: json['repost'],
      createdAt: json['created_at'],
    );
  }
}

class UserModel {
  final int id;
  final String? firstName;
  final String? lastName;
  final String username;
  final String email;
  final String? profileImage;
  final String? occupation;
  final LocationModel location;

  UserModel({
    required this.id,
    this.firstName,
    this.lastName,
    required this.username,
    required this.email,
    this.profileImage,
    this.occupation,
    required this.location,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      firstName: json['first_name'],
      lastName: json['last_name'],
      username: json['username'],
      email: json['email'],
      profileImage: json['profile_image'],
      occupation: json['occupation'],
      location: LocationModel.fromJson(json['location']),
    );
  }
}

class LocationModel {
  final String country;
  final String? state;
  final String? city;

  LocationModel({
    required this.country,
    this.state,
    this.city,
  });

  factory LocationModel.fromJson(Map<String, dynamic> json) {
    return LocationModel(
      country: json['country'],
      state: json['state'],
      city: json['city'],
    );
  }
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

  factory FileModel.fromJson(Map<String, dynamic> json) {
    return FileModel(
      postId: json['post_id'],
      fileId: json['file_id'],
      file: json['file'],
      fileType: json['file_type'],
      fileFormatType: json['file_format_type'],
    );
  }
}

class HashtagModel {
  final String name;

  HashtagModel({required this.name});

  factory HashtagModel.fromJson(Map<String, dynamic> json) {
    return HashtagModel(
      name: json['name'],
    );
  }
}

class ReactionUserModel {
  final int id;
  final String username;
  final String? firstName;
  final String? lastName;
  final String? profileImage;
  final int reactionType;

  ReactionUserModel({
    required this.id,
    required this.username,
    this.firstName,
    this.lastName,
    this.profileImage,
    required this.reactionType,
  });

  factory ReactionUserModel.fromJson(Map<String, dynamic> json) {
    return ReactionUserModel(
      id: json['id'],
      username: json['username'],
      firstName: json['first_name'],
      lastName: json['last_name'],
      profileImage: json['profile_image'],
      reactionType: json['reaction_type'],
    );
  }
}

class ReactionCountModel {
  final int likeCount;
  final int dislikeCount;
  final int loveCount;
  final int sadCount;
  final int angryCount;

  ReactionCountModel({
    required this.likeCount,
    required this.dislikeCount,
    required this.loveCount,
    required this.sadCount,
    required this.angryCount,
  });

  factory ReactionCountModel.fromJson(Map<String, dynamic> json) {
    return ReactionCountModel(
      likeCount: json['like_count'],
      dislikeCount: json['dislike_count'],
      loveCount: json['love_count'],
      sadCount: json['sad_count'],
      angryCount: json['angry_count'],
    );
  }
}
