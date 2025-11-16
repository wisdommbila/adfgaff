// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'my_events.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MyEvents _$MyEventsFromJson(Map<String, dynamic> json) => MyEvents(
      upcomingEvents: (json['upcoming-events'] as List<dynamic>)
          .map((e) => Event.fromJson(e as Map<String, dynamic>?))
          .toList(),
      activeEvents: (json['active-events'] as List<dynamic>)
          .map((e) => Event.fromJson(e as Map<String, dynamic>?))
          .toList(),
      pastEvents: (json['past-event'] as List<dynamic>)
          .map((e) => Event.fromJson(e as Map<String, dynamic>?))
          .toList(),
    );

Map<String, dynamic> _$MyEventsToJson(MyEvents instance) => <String, dynamic>{
      'upcoming-events': instance.upcomingEvents,
      'active-events': instance.activeEvents,
      'past-event': instance.pastEvents,
    };
