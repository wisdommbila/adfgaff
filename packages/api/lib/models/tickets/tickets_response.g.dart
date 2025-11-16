// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tickets_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TicketsResponse _$TicketsResponseFromJson(Map<String, dynamic> json) =>
    TicketsResponse(
      categories: TicketCategories.fromJson(
          json['categories'] as Map<String, dynamic>?),
      data: Tickets.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$TicketsResponseToJson(TicketsResponse instance) =>
    <String, dynamic>{
      'categories': instance.categories,
      'data': instance.data,
    };
