// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_overview.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AccountOverview _$AccountOverviewFromJson(Map<String, dynamic> json) =>
    AccountOverview(
      id: (json['id'] as num?)?.toInt() ?? 0,
      currentBalance: json['current_balance'] as num? ?? 0,
      totalEarning: json['total_earning'] as num? ?? 0,
      totalTicketsSold: (json['total_tickets_sold'] as num?)?.toInt() ?? 0,
      totalEvent: (json['total_event'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$AccountOverviewToJson(AccountOverview instance) =>
    <String, dynamic>{
      'id': instance.id,
      'current_balance': instance.currentBalance,
      'total_earning': instance.totalEarning,
      'total_tickets_sold': instance.totalTicketsSold,
      'total_event': instance.totalEvent,
    };
