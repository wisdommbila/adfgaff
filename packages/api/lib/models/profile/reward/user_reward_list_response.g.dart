// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_reward_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserRewardListResponse _$UserRewardListResponseFromJson(
        Map<String, dynamic> json) =>
    UserRewardListResponse(
      message: json['message'] as String,
      status: json['status'] as bool,
      data: (json['data'] as List<dynamic>)
          .map((e) => UserReward.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$UserRewardListResponseToJson(
        UserRewardListResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'status': instance.status,
      'data': instance.data,
    };
