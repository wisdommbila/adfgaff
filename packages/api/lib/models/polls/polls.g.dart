// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'polls.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Polls _$PollsFromJson(Map<String, dynamic> json) => Polls(
      id: (json['id'] as num).toInt(),
      options: (json['options'] as List<dynamic>)
          .map((e) => PollOption.fromJson(e as Map<String, dynamic>?))
          .toList(),
      question: json['question'] as String,
      isPaid: json['is_paid'] as bool,
      isClosed: json['is_closed'] as bool,
      amount: json['amount'] as String,
      pollType: json['poll_type'] as String,
      pollAccess: json['poll_access'] as String? ?? '',
      closeTime: json['close_time'] as String,
      mediaFile: json['media_file'] as String? ?? '',
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
      creator: Creator.fromJson(json['creator'] as Map<String, dynamic>?),
      totalVotes: (json['total_votes'] as num).toInt(),
      views: (json['views'] as num?)?.toInt() ?? 0,
      paystack: getPaystackFromJson(json['paystack']),
    );

Map<String, dynamic> _$PollsToJson(Polls instance) => <String, dynamic>{
      'id': instance.id,
      'options': instance.options,
      'question': instance.question,
      'is_paid': instance.isPaid,
      'is_closed': instance.isClosed,
      'amount': instance.amount,
      'poll_type': instance.pollType,
      'poll_access': instance.pollAccess,
      'close_time': instance.closeTime,
      'media_file': instance.mediaFile,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'creator': instance.creator,
      'total_votes': instance.totalVotes,
      'views': instance.views,
      'paystack': instance.paystack,
    };
