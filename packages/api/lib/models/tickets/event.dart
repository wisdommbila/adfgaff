import 'package:api/models/tickets/ticket_type.dart';
import 'package:json_annotation/json_annotation.dart';


part 'event.g.dart';

@JsonSerializable()
class Event {
  final String id;
  final String title;
  final String description;
  @JsonKey(name: "event_image", defaultValue: '')
  final String eventImage;
  @JsonKey(name: "venue_name")
  final String venueName;
  @JsonKey(name: "venue_address")
  final String venueAddress;
  @JsonKey(name: "event_category")
  final String eventCategory;
  @JsonKey(name: "start_date")
  final String startDate;
  @JsonKey(name: "start_time")
  final String startTime;
  @JsonKey(name: "end_date")
  final String endDate;
  @JsonKey(name: "end_time")
  final String endTime;
  @JsonKey(name: "ticket_types", defaultValue: [])
  final List<TicketType> ticketTypes;
  @JsonKey(name: "show_tickets_remaining")
  final bool showTicketsRemaining;
  @JsonKey(name: "is_public")
  final bool isPublic;
  @JsonKey(name: "is_private")
  final bool isPrivate;
  @JsonKey(name: "transaction_fee_option")
  final String transactionFeeOption;

  Event({
    required this.id,
    required this.title,
    required this.description,
    required this.eventImage,
    required this.venueName,
    required this.venueAddress,
    required this.eventCategory,
    required this.startDate,
    required this.startTime,
    required this.endDate,
    required this.endTime,
    required this.ticketTypes,
    required this.showTicketsRemaining,
    required this.isPublic,
    required this.isPrivate,
    required this.transactionFeeOption,
  });

  factory Event.fromJson(Map<String, dynamic>? json) =>
      _$EventFromJson(json ?? {});
  Map<String, dynamic> toJson() => _$EventToJson(this);
}