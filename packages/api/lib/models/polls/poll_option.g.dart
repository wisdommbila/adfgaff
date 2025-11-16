// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'poll_option.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PollOption _$PollOptionFromJson(Map<String, dynamic> json) => PollOption(
      voters: (json['voters'] as List<dynamic>?)
              ?.map((e) => ProfileInfo.fromJson(e as Map<String, dynamic>?))
              .toList() ??
          [],
      id: (json['id'] as num).toInt(),
      content: json['content'] as String? ?? '',
      votes: (json['votes'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$PollOptionToJson(PollOption instance) =>
    <String, dynamic>{
      'id': instance.id,
      'content': instance.content,
      'votes': instance.votes,
      'voters': instance.voters,
    };
