// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'polls_list.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PollsList _$PollsListFromJson(Map<String, dynamic> json) => PollsList(
      message: json['message'] as String,
      status: json['status'] as bool,
      data: (json['data'] as List<dynamic>)
          .map((e) => Polls.fromJson(e as Map<String, dynamic>?))
          .toList(),
    );

Map<String, dynamic> _$PollsListToJson(PollsList instance) => <String, dynamic>{
      'message': instance.message,
      'status': instance.status,
      'data': instance.data,
    };
