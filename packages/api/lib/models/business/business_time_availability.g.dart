// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'business_time_availability.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BusinessTimeAvailability _$BusinessTimeAvailabilityFromJson(
        Map<String, dynamic> json) =>
    BusinessTimeAvailability(
      id: (json['id'] as num?)?.toInt(),
      openFrom: json['open_from'] as String?,
      closeAt: json['close_at'] as String?,
    );

Map<String, dynamic> _$BusinessTimeAvailabilityToJson(
        BusinessTimeAvailability instance) =>
    <String, dynamic>{
      'id': instance.id,
      'open_from': instance.openFrom,
      'close_at': instance.closeAt,
    };
