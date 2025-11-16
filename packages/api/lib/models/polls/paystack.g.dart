// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paystack.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Paystack _$PaystackFromJson(Map<String, dynamic> json) => Paystack(
      authorizationUrl: json['authorization_url'] as String,
      accessCode: json['access_code'] as String,
      reference: json['reference'] as String,
    );

Map<String, dynamic> _$PaystackToJson(Paystack instance) => <String, dynamic>{
      'authorization_url': instance.authorizationUrl,
      'access_code': instance.accessCode,
      'reference': instance.reference,
    };
