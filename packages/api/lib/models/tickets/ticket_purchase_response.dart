import 'package:json_annotation/json_annotation.dart';

import '../polls/paystack.dart';

part 'ticket_purchase_response.g.dart';

@JsonSerializable()
class TicketPurchaseResponse {
  final String message;
  final TicketData data;
  final Paystack paystack;

  TicketPurchaseResponse({
    required this.message,
    required this.data,
    required this.paystack,
  });

  factory TicketPurchaseResponse.fromJson(Map<String, dynamic> json) =>
      _$TicketPurchaseResponseFromJson(json);

  Map<String, dynamic> toJson() => _$TicketPurchaseResponseToJson(this);
}

@JsonSerializable()
class TicketData {
  final String id;
  final EventInfo event;
  @JsonKey(name: 'first_name')
  final String firstName;
  @JsonKey(name: 'last_name')
  final String lastName;
  final String email;
  final String address;
  @JsonKey(name: 'regular_ticket_type')
  final String regularTicketType;
  @JsonKey(name: 'regular_ticket')
  final int regularTicket;
  @JsonKey(name: 'vip_ticket_type')
  final String vipTicketType;
  @JsonKey(name: 'vip_ticket')
  final int vipTicket;
  final double amount;
  final String date;

  TicketData({
    required this.id,
    required this.event,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.address,
    required this.regularTicketType,
    required this.regularTicket,
    required this.vipTicketType,
    required this.vipTicket,
    required this.amount,
    required this.date,
  });

  factory TicketData.fromJson(Map<String, dynamic> json) =>
      _$TicketDataFromJson(json);

  Map<String, dynamic> toJson() => _$TicketDataToJson(this);
}

@JsonSerializable()
class EventInfo {
  final String id;
  final String title;
  final String description;

  EventInfo({
    required this.id,
    required this.title,
    required this.description,
  });

  factory EventInfo.fromJson(Map<String, dynamic> json) =>
      _$EventInfoFromJson(json);

  Map<String, dynamic> toJson() => _$EventInfoToJson(this);
}
