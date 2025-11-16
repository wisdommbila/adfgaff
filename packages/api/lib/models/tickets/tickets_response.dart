import 'package:api/models/tickets/ticket_categories.dart';
import 'package:api/models/tickets/tickets.dart';
import 'package:json_annotation/json_annotation.dart';

part 'tickets_response.g.dart';

@JsonSerializable()
class TicketsResponse {
  final TicketCategories categories;
  final Tickets data;

  TicketsResponse({
    required this.categories,
    required this.data,
  });

  factory TicketsResponse.fromJson(Map<String, dynamic>? json) =>
      _$TicketsResponseFromJson(json ?? {});
  Map<String, dynamic> toJson() => _$TicketsResponseToJson(this);

}
