// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'job_post_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

JobPostResponse _$JobPostResponseFromJson(Map<String, dynamic> json) =>
    JobPostResponse(
      status: json['status'] as bool,
      message: json['message'] as String,
      data: Data.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$JobPostResponseToJson(JobPostResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

Data _$DataFromJson(Map<String, dynamic> json) => Data(
      jobPosts: (json['job_posts'] as List<dynamic>)
          .map((e) => JobPost.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
      'job_posts': instance.jobPosts,
    };

JobPost _$JobPostFromJson(Map<String, dynamic> json) => JobPost(
      post: (json['post'] as num).toInt(),
      jobTitle: json['job_title'] as String,
      companyName: json['company_name'] as String,
      location: json['location'] as String,
      minSalary: (json['min_salary'] as num).toInt(),
      maxSalary: (json['max_salary'] as num).toInt(),
      period: (json['period'] as num).toInt(),
      jobDescription: json['job_description'] as String,
      totalApplicants: (json['total_applicants'] as num).toInt(),
      createdAt: json['created_at'] as String,
      user: User.fromJson(json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$JobPostToJson(JobPost instance) => <String, dynamic>{
      'post': instance.post,
      'job_title': instance.jobTitle,
      'company_name': instance.companyName,
      'location': instance.location,
      'min_salary': instance.minSalary,
      'max_salary': instance.maxSalary,
      'period': instance.period,
      'job_description': instance.jobDescription,
      'total_applicants': instance.totalApplicants,
      'created_at': instance.createdAt,
      'user': instance.user,
    };

User _$UserFromJson(Map<String, dynamic> json) => User(
      id: (json['id'] as num).toInt(),
      firstName: json['first_name'] as String?,
      lastName: json['last_name'] as String?,
      username: json['username'] as String,
      email: json['email'] as String,
      profileImage: json['profile_image'] as String,
      occupation: json['occupation'] as String,
      location: Location.fromJson(json['location'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
      'id': instance.id,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'username': instance.username,
      'email': instance.email,
      'profile_image': instance.profileImage,
      'occupation': instance.occupation,
      'location': instance.location,
    };

Location _$LocationFromJson(Map<String, dynamic> json) => Location(
      country: json['country'] as String,
      state: json['state'] as String,
      city: json['city'] as String,
    );

Map<String, dynamic> _$LocationToJson(Location instance) => <String, dynamic>{
      'country': instance.country,
      'state': instance.state,
      'city': instance.city,
    };
