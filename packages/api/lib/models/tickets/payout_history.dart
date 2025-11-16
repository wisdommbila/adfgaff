import 'package:api/models/tickets/withdrawal_response.dart';
import 'package:json_annotation/json_annotation.dart';

part 'payout_history.g.dart';

@JsonSerializable()
class PayoutHistory {
  final String message;
  final bool status;
  final List<WithdrawalData> data;

  PayoutHistory({
    required this.message,
    required this.status,
    required this.data,
  });

  factory PayoutHistory.fromJson(Map<String, dynamic> json) =>
      _$PayoutHistoryFromJson(json);
  Map<String, dynamic> toJson() => _$PayoutHistoryToJson(this);
}
