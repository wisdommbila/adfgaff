// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ticket_purchase_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TicketPurchaseResponse _$TicketPurchaseResponseFromJson(
        Map<String, dynamic> json) =>
    TicketPurchaseResponse(
      message: json['message'] as String,
      data: TicketData.fromJson(json['data'] as Map<String, dynamic>),
      paystack: Paystack.fromJson(json['paystack'] as Map<String, dynamic>?),
    );

Map<String, dynamic> _$TicketPurchaseResponseToJson(
        TicketPurchaseResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'data': instance.data,
      'paystack': instance.paystack,
    };

TicketData _$TicketDataFromJson(Map<String, dynamic> json) => TicketData(
      id: json['id'] as String,
      event: EventInfo.fromJson(json['event'] as Map<String, dynamic>),
      firstName: json['first_name'] as String,
      lastName: json['last_name'] as String,
      email: json['email'] as String,
      address: json['address'] as String,
      regularTicketType: json['regular_ticket_type'] as String,
      regularTicket: (json['regular_ticket'] as num).toInt(),
      vipTicketType: json['vip_ticket_type'] as String,
      vipTicket: (json['vip_ticket'] as num).toInt(),
      amount: (json['amount'] as num).toDouble(),
      date: json['date'] as String,
    );

Map<String, dynamic> _$TicketDataToJson(TicketData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'event': instance.event,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'email': instance.email,
      'address': instance.address,
      'regular_ticket_type': instance.regularTicketType,
      'regular_ticket': instance.regularTicket,
      'vip_ticket_type': instance.vipTicketType,
      'vip_ticket': instance.vipTicket,
      'amount': instance.amount,
      'date': instance.date,
    };

EventInfo _$EventInfoFromJson(Map<String, dynamic> json) => EventInfo(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
    );

Map<String, dynamic> _$EventInfoToJson(EventInfo instance) => <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
    };
