// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_reward_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserRewardResponse _$UserRewardResponseFromJson(Map<String, dynamic> json) =>
    UserRewardResponse(
      message: json['message'] as String,
      status: json['status'] as bool,
      data: UserReward.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UserRewardResponseToJson(UserRewardResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'status': instance.status,
      'data': instance.data,
    };
