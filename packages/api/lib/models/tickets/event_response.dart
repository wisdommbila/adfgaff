import 'package:api/models/tickets/event.dart';
import 'package:json_annotation/json_annotation.dart';

part 'event_response.g.dart';

@JsonSerializable()
class EventResponse {
  final String message;
  final Event data;

 const EventResponse({required this.message, required this.data});

  factory EventResponse.fromJson(Map<String, dynamic>? json) =>
      _$EventResponseFromJson(json ?? {});
  Map<String, dynamic> toJson() => _$EventResponseToJson(this);
}
