// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tickets.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Tickets _$TicketsFromJson(Map<String, dynamic> json) => Tickets(
      eventsThisWeek: (json['events_this_week'] as List<dynamic>?)
              ?.map((e) => Event.fromJson(e as Map<String, dynamic>?))
              .toList() ??
          [],
      popularEvents: (json['popular_events'] as List<dynamic>?)
              ?.map((e) => Event.fromJson(e as Map<String, dynamic>?))
              .toList() ??
          [],
      promotedEvents: (json['promoted_events'] as List<dynamic>?)
              ?.map((e) => Event.fromJson(e as Map<String, dynamic>?))
              .toList() ??
          [],
    );

Map<String, dynamic> _$TicketsToJson(Tickets instance) => <String, dynamic>{
      'events_this_week': instance.eventsThisWeek,
      'popular_events': instance.popularEvents,
      'promoted_events': instance.promotedEvents,
    };
