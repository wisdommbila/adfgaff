// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reaction.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Reaction _$ReactionFromJson(Map<String, dynamic> json) => Reaction(
      likeCount: (json['like_count'] as num).toInt(),
      dislikeCount: (json['dislike_count'] as num).toInt(),
      loveCount: (json['love_count'] as num).toInt(),
      sadCount: (json['sad_count'] as num).toInt(),
      angryCount: (json['angry_count'] as num).toInt(),
    );

Map<String, dynamic> _$ReactionToJson(Reaction instance) => <String, dynamic>{
      'like_count': instance.likeCount,
      'dislike_count': instance.dislikeCount,
      'love_count': instance.loveCount,
      'sad_count': instance.sadCount,
      'angry_count': instance.angryCount,
    };
