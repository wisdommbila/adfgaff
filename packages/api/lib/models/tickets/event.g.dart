// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Event _$EventFromJson(Map<String, dynamic> json) => Event(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      eventImage: json['event_image'] as String? ?? '',
      venueName: json['venue_name'] as String,
      venueAddress: json['venue_address'] as String,
      eventCategory: json['event_category'] as String,
      startDate: json['start_date'] as String,
      startTime: json['start_time'] as String,
      endDate: json['end_date'] as String,
      endTime: json['end_time'] as String,
      ticketTypes: (json['ticket_types'] as List<dynamic>?)
              ?.map((e) => TicketType.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      showTicketsRemaining: json['show_tickets_remaining'] as bool,
      isPublic: json['is_public'] as bool,
      isPrivate: json['is_private'] as bool,
      transactionFeeOption: json['transaction_fee_option'] as String,
    );

Map<String, dynamic> _$EventToJson(Event instance) => <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'event_image': instance.eventImage,
      'venue_name': instance.venueName,
      'venue_address': instance.venueAddress,
      'event_category': instance.eventCategory,
      'start_date': instance.startDate,
      'start_time': instance.startTime,
      'end_date': instance.endDate,
      'end_time': instance.endTime,
      'ticket_types': instance.ticketTypes,
      'show_tickets_remaining': instance.showTicketsRemaining,
      'is_public': instance.isPublic,
      'is_private': instance.isPrivate,
      'transaction_fee_option': instance.transactionFeeOption,
    };
