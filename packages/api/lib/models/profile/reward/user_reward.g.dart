// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_reward.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserReward _$UserRewardFromJson(Map<String, dynamic> json) => UserReward(
      id: (json['id'] as num?)?.toInt(),
      acknowledge: json['acknowledge'] as String?,
      point: (json['point'] as num?)?.toDouble(),
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$UserRewardToJson(UserReward instance) =>
    <String, dynamic>{
      'id': instance.id,
      'acknowledge': instance.acknowledge,
      'point': instance.point,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
