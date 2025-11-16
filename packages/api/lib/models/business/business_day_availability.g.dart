// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'business_day_availability.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BusinessDayAvailability _$BusinessDayAvailabilityFromJson(
        Map<String, dynamic> json) =>
    BusinessDayAvailability(
      id: (json['id'] as num?)?.toInt(),
      monday: json['monday'] == null
          ? null
          : BusinessTimeAvailability.fromJson(
              json['monday'] as Map<String, dynamic>),
      tuesday: json['tuesday'] == null
          ? null
          : BusinessTimeAvailability.fromJson(
              json['tuesday'] as Map<String, dynamic>),
      wednesday: json['wednesday'] == null
          ? null
          : BusinessTimeAvailability.fromJson(
              json['wednesday'] as Map<String, dynamic>),
      thursday: json['thursday'] == null
          ? null
          : BusinessTimeAvailability.fromJson(
              json['thursday'] as Map<String, dynamic>),
      friday: json['friday'] == null
          ? null
          : BusinessTimeAvailability.fromJson(
              json['friday'] as Map<String, dynamic>),
      saturday: json['saturday'] == null
          ? null
          : BusinessTimeAvailability.fromJson(
              json['saturday'] as Map<String, dynamic>),
      sunday: json['sunday'] == null
          ? null
          : BusinessTimeAvailability.fromJson(
              json['sunday'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$BusinessDayAvailabilityToJson(
        BusinessDayAvailability instance) =>
    <String, dynamic>{
      'id': instance.id,
      'monday': instance.monday,
      'tuesday': instance.tuesday,
      'wednesday': instance.wednesday,
      'thursday': instance.thursday,
      'friday': instance.friday,
      'saturday': instance.saturday,
      'sunday': instance.sunday,
    };
