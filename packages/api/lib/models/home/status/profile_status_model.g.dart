// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_status_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProfileStatusModel _$ProfileStatusModelFromJson(Map<String, dynamic> json) =>
    ProfileStatusModel(
      profilePicture: json['profile_picture'] as String?,
      coverImage: json['cover_image'] as String?,
      alreadyStick: json['already_stick'] as bool?,
      alreadySticking: json['already_sticking'] as bool?,
    );

Map<String, dynamic> _$ProfileStatusModelToJson(ProfileStatusModel instance) =>
    <String, dynamic>{
      'profile_picture': instance.profilePicture,
      'cover_image': instance.coverImage,
      'already_stick': instance.alreadyStick,
      'already_sticking': instance.alreadySticking,
    };
