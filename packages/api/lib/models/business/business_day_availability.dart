// business_day_availability.dart
import 'package:json_annotation/json_annotation.dart';
import 'business_time_availability.dart';

part 'business_day_availability.g.dart'; // Generated file

@JsonSerializable()
class BusinessDayAvailability {
  final int? id;
  final BusinessTimeAvailability? monday;
  final BusinessTimeAvailability? tuesday;
  final BusinessTimeAvailability? wednesday;
  final BusinessTimeAvailability? thursday;
  final BusinessTimeAvailability? friday;
  final BusinessTimeAvailability? saturday;
  final BusinessTimeAvailability? sunday;

  BusinessDayAvailability({
    this.id,
    this.monday,
    this.tuesday,
    this.wednesday,
    this.thursday,
    this.friday,
    this.saturday,
    this.sunday,
  });

  factory BusinessDayAvailability.fromJson(Map<String, dynamic> json) =>
      _$BusinessDayAvailabilityFromJson(json);

  Map<String, dynamic> toJson() => _$BusinessDayAvailabilityToJson(this);
}
