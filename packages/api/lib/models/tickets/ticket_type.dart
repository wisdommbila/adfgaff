import 'package:json_annotation/json_annotation.dart';

part 'ticket_type.g.dart';

@JsonSerializable()
class TicketType {
  final String name;
  final int quantity;
  final double price;

  TicketType({
    required this.name,
    required this.quantity,
    required this.price,
  });

  factory TicketType.fromJson(Map<String, dynamic> json) =>
      _$TicketTypeFromJson(json);
  Map<String, dynamic> toJson() => _$TicketTypeToJson(this);
}