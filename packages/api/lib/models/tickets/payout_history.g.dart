// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payout_history.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PayoutHistory _$PayoutHistoryFromJson(Map<String, dynamic> json) =>
    PayoutHistory(
      message: json['message'] as String,
      status: json['status'] as bool,
      data: (json['data'] as List<dynamic>)
          .map((e) => WithdrawalData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PayoutHistoryToJson(PayoutHistory instance) =>
    <String, dynamic>{
      'message': instance.message,
      'status': instance.status,
      'data': instance.data,
    };
