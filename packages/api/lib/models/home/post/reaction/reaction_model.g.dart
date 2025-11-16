// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reaction_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReactionModel _$ReactionModelFromJson(Map<String, dynamic> json) =>
    ReactionModel(
      c: (json['c'] as num).toInt(),
      user: (json['user'] as num).toInt(),
      reactionType: (json['reaction_type'] as num).toInt(),
      createdAt: json['created_at'] as String,
    );

Map<String, dynamic> _$ReactionModelToJson(ReactionModel instance) =>
    <String, dynamic>{
      'c': instance.c,
      'user': instance.user,
      'reaction_type': instance.reactionType,
      'created_at': instance.createdAt,
    };
