import 'package:json_annotation/json_annotation.dart';

part 'job_post_model.g.dart';

@JsonSerializable()
class JobPostResponse {
  final bool status;
  final String message;
  final Data data;

  JobPostResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory JobPostResponse.fromJson(Map<String, dynamic> json) => _$JobPostResponseFromJson(json);
  Map<String, dynamic> toJson() => _$JobPostResponseToJson(this);
}

@JsonSerializable()
class Data {
  @JsonKey(name: 'job_posts')
  final List<JobPost> jobPosts;

  Data({
    required this.jobPosts,
  });

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);
  Map<String, dynamic> toJson() => _$DataToJson(this);
}

@JsonSerializable()
class JobPost {
  final int post;
  @JsonKey(name: 'job_title')
  final String jobTitle;
  @JsonKey(name: 'company_name')
  final String companyName;
  final String location;
  @JsonKey(name: 'min_salary')
  final int minSalary;
  @JsonKey(name: 'max_salary')
  final int maxSalary;
  final int period;
  @JsonKey(name: 'job_description')
  final String jobDescription;
  @JsonKey(name: 'total_applicants')
  final int totalApplicants;
  @JsonKey(name: 'created_at')
  final String createdAt;
  final User user;

  JobPost({
    required this.post,
    required this.jobTitle,
    required this.companyName,
    required this.location,
    required this.minSalary,
    required this.maxSalary,
    required this.period,
    required this.jobDescription,
    required this.totalApplicants,
    required this.createdAt,
    required this.user,
  });

  factory JobPost.fromJson(Map<String, dynamic> json) => _$JobPostFromJson(json);
  Map<String, dynamic> toJson() => _$JobPostToJson(this);
}

@JsonSerializable()
class User {
  final int id;
  @JsonKey(name: 'first_name')
  final String? firstName;
  @JsonKey(name: 'last_name')
  final String? lastName;
  final String username;
  final String email;
  @JsonKey(name: 'profile_image')
  final String profileImage;
  final String occupation;
  final Location location;

  User({
    required this.id,
    this.firstName,
    this.lastName,
    required this.username,
    required this.email,
    required this.profileImage,
    required this.occupation,
    required this.location,
  });

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
  Map<String, dynamic> toJson() => _$UserToJson(this);
}

@JsonSerializable()
class Location {
  final String country;
  final String state;
  final String city;

  Location({
    required this.country,
    required this.state,
    required this.city,
  });

  factory Location.fromJson(Map<String, dynamic> json) => _$LocationFromJson(json);
  Map<String, dynamic> toJson() => _$LocationToJson(this);
}
