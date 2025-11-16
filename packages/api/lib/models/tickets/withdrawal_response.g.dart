// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'withdrawal_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WithdrawalResponse _$WithdrawalResponseFromJson(Map<String, dynamic> json) =>
    WithdrawalResponse(
      message: json['message'] as String,
      data: WithdrawalData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$WithdrawalResponseToJson(WithdrawalResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'data': instance.data,
    };

WithdrawalData _$WithdrawalDataFromJson(Map<String, dynamic> json) =>
    WithdrawalData(
      bankName: json['bank_name'] as String,
      accountName: json['account_name'] as String,
      accountNumber: json['account_number'] as String,
      amount: (json['amount'] as num).toDouble(),
    );

Map<String, dynamic> _$WithdrawalDataToJson(WithdrawalData instance) =>
    <String, dynamic>{
      'bank_name': instance.bankName,
      'account_name': instance.accountName,
      'account_number': instance.accountNumber,
      'amount': instance.amount,
    };
