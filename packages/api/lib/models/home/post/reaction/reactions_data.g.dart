// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reactions_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReactionsData _$ReactionsDataFromJson(Map<String, dynamic> json) =>
    ReactionsData(
      userReactions: (json['user_reactions'] as List<dynamic>)
          .map((e) => ProfileInfo.fromJson(e as Map<String, dynamic>?))
          .toList(),
      reactions: Reaction.fromJson(json['reactions'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ReactionsDataToJson(ReactionsData instance) =>
    <String, dynamic>{
      'user_reactions': instance.userReactions,
      'reactions': instance.reactions,
    };
