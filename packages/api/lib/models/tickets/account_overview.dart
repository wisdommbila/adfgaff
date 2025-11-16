import 'package:json_annotation/json_annotation.dart';

part 'account_overview.g.dart';

@JsonSerializable()
class AccountOverview {
  @JsonKey(defaultValue: 0)
  final int id;
  @JsonKey(name: 'current_balance', defaultValue: 0)
  final num currentBalance;
  @JsonKey(name: 'total_earning', defaultValue: 0)
  final num totalEarning;
  @JsonKey(name: 'total_tickets_sold', defaultValue: 0)
  final int totalTicketsSold;
  @JsonKey(name: 'total_event', defaultValue: 0)
  final int totalEvent;

  AccountOverview({
    required this.id,
    required this.currentBalance,
    required this.totalEarning,
    required this.totalTicketsSold,
    required this.totalEvent,
  });

  factory AccountOverview.fromJson(Map<String, dynamic>? json) =>
      _$AccountOverviewFromJson(json ?? {});
  Map<String, dynamic> toJson() => _$AccountOverviewToJson(this);
}
