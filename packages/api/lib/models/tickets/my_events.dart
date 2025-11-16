import 'package:json_annotation/json_annotation.dart';

import 'event.dart';

part 'my_events.g.dart';

@JsonSerializable()
class MyEvents {
  @JsonKey(name: 'upcoming-events')
  final List<Event> upcomingEvents;
  @JsonKey(name: 'active-events')
  final List<Event> activeEvents;
  @JsonKey(name: 'past-event')
  final List<Event> pastEvents;

  MyEvents({
    required this.upcomingEvents,
    required this.activeEvents,
    required this.pastEvents,
  });

  factory MyEvents.fromJson(Map<String, dynamic>? json) =>
      _$MyEventsFromJson(json ?? {});
  Map<String, dynamic> toJson() => _$MyEventsToJson(this);
}
