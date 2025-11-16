import 'package:json_annotation/json_annotation.dart';

part 'ticket_categories.g.dart';

@JsonSerializable()
class TicketCategories {
  @JsonKey(name: 'Festival')
  final int festival;
  @JsonKey(name: 'Concerts')
  final int concerts;
  @JsonKey(name: 'Fashion')
  final int fashion;
  @JsonKey(name: 'Others')
  final int others;

  TicketCategories({
    required this.festival,
    required this.concerts,
    required this.fashion,
    required this.others,
  });
  factory TicketCategories.fromJson(Map<String, dynamic>? json) =>
      _$TicketCategoriesFromJson(json ?? {});
  Map<String, dynamic> toJson() => _$TicketCategoriesToJson(this);
}
