import 'dart:convert';

StatusResponse statusResponseFromJson(String str) =>
    StatusResponse.fromJson(json.decode(str));

String statusResponseToJson(StatusResponse data) => json.encode(data.toJson());

class StatusResponse {
  final List<Status> status;

  StatusResponse({required this.status});

  factory StatusResponse.fromJson(Map<String, dynamic> json) => StatusResponse(
        status:
            List<Status>.from(json["status"].map((x) => Status.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": List<dynamic>.from(status.map((x) => x.toJson())),
      };
}

class Status {
  final int id;
  final User user;
  final String caption;
  final String? file;
  final List<dynamic>? taggedUsers;
  final DateTime createdAt;

  Status({
    required this.id,
    required this.user,
    required this.caption,
    this.file,
    this.taggedUsers,
    required this.createdAt,
  });

  factory Status.fromJson(Map<String, dynamic> json) => Status(
        id: json["id"],
        user: User.fromJson(json["user"]),
        caption: json["caption"] ?? "",
        file: json["file"],
        taggedUsers:
            List<dynamic>.from(json["tagged_users"].map((x) => x) ?? []),
        createdAt: DateTime.parse(json["created_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user": user.toJson(),
        "caption": caption,
        "file": file,
        "tagged_users": List<dynamic>.from(taggedUsers!.map((x) => x)),
        "created_at": createdAt.toIso8601String(),
      };
}

class User {
  final int id;
  final String username;
  final String phoneNumber;
  final String email;
  final bool isVerified;
  final String? firstName;
  final String? lastName;
  final Profile? profile;

  User({
    required this.id,
    required this.username,
    required this.phoneNumber,
    required this.email,
    required this.isVerified,
    this.firstName,
    this.lastName,
    required this.profile,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
        id: json["id"],
        username: json["username"],
        phoneNumber: json["phone_number"],
        email: json["email"],
        isVerified: json["is_verified"],
        firstName: json["first_name"],
        lastName: json["last_name"],
        profile: Profile.fromJson(json["profile"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "username": username,
        "phone_number": phoneNumber,
        "email": email,
        "is_verified": isVerified,
        "first_name": firstName,
        "last_name": lastName,
        "profile": profile?.toJson(),
      };
}

class Profile {
  final String? profilePicture;
  final String? coverImage;
  final String? profileImage;
  final bool alreadyStick;
  final bool alreadySticking;

  Profile({
    this.profilePicture,
    this.coverImage,
    required this.profileImage,
    required this.alreadyStick,
    required this.alreadySticking,
  });

  factory Profile.fromJson(Map<String, dynamic> json) => Profile(
        profilePicture: json["profile_picture"] ?? "",
        coverImage: json["cover_image"] ?? "",
        profileImage: json["profile_image"] ?? "",
        alreadyStick: json["already_stick"],
        alreadySticking: json["already_sticking"],
      );

  Map<String, dynamic> toJson() => {
        "profile_picture": profilePicture,
        "cover_image": coverImage,
        "profile_image": profileImage,
        "already_stick": alreadyStick,
        "already_sticking": alreadySticking,
      };
}
