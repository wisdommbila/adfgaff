// business_time_availability.dart
import 'package:json_annotation/json_annotation.dart';

part 'business_time_availability.g.dart'; // Generated file

@JsonSerializable()
class BusinessTimeAvailability {
  final int? id;
  @JsonKey(name: 'open_from')
  final String? openFrom;
  @JsonKey(name: 'close_at')
  final String? closeAt;

  BusinessTimeAvailability({
    this.id,
    this.openFrom,
    this.closeAt,
  });

  factory BusinessTimeAvailability.fromJson(Map<String, dynamic> json) =>
      _$BusinessTimeAvailabilityFromJson(json);

  Map<String, dynamic> toJson() => _$BusinessTimeAvailabilityToJson(this);
}
