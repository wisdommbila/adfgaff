import 'package:json_annotation/json_annotation.dart';

part 'withdrawal_response.g.dart';

@JsonSerializable()
class WithdrawalResponse {
  final String message;
  final WithdrawalData data;

  WithdrawalResponse({
    required this.message,
    required this.data,
  });

  factory WithdrawalResponse.fromJson(Map<String, dynamic> json) =>
      _$WithdrawalResponseFromJson(json);
  Map<String, dynamic> toJson() => _$WithdrawalResponseToJson(this);
}

@JsonSerializable()
class WithdrawalData {
  @JsonKey(name: 'bank_name')
  final String bankName;
  @JsonKey(name: 'account_name')
  final String accountName;
  @JsonKey(name: 'account_number')
  final String accountNumber;
  final double amount;

  WithdrawalData({
    required this.bankName,
    required this.accountName,
    required this.accountNumber,
    required this.amount,
  });

  factory WithdrawalData.fromJson(Map<String, dynamic> json) =>
      _$WithdrawalDataFromJson(json);

  Map<String, dynamic> toJson() => _$WithdrawalDataToJson(this);
}
