import 'package:json_annotation/json_annotation.dart';
import 'event.dart';

part 'tickets.g.dart';

@JsonSerializable()
class Tickets {
  @JsonKey(name: "events_this_week", defaultValue: [])
  final List<Event> eventsThisWeek;
  @JsonKey(name: "popular_events", defaultValue: [])
  final List<Event> popularEvents;
  @JsonKey(name: "promoted_events", defaultValue: [])
  final List<Event> promotedEvents;

  Tickets({
    required this.eventsThisWeek,
    required this.popularEvents,
    required this.promotedEvents,
  });

  factory Tickets.fromJson(Map<String, dynamic> json) =>
      _$TicketsFromJson(json);
  Map<String, dynamic> toJson() => _$TicketsToJson(this);
}

