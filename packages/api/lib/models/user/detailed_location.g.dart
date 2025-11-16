// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'detailed_location.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DetailedLocation _$DetailedLocationFromJson(Map<String, dynamic> json) =>
    DetailedLocation(
      as: json['as'] as String?,
      isp: json['isp'] as String?,
      lat: (json['lat'] as num?)?.toDouble(),
      lon: (json['lon'] as num?)?.toDouble(),
      org: json['org'] as String?,
      zip: json['zip'] as String?,
      city: json['city'] as String?,
      query: json['query'] as String?,
      region: json['region'] as String?,
      status: json['status'] as String?,
      country: json['country'] as String?,
      timezone: json['timezone'] as String?,
      regionName: json['regionName'] as String?,
      countryCode: json['countryCode'] as String?,
    );

Map<String, dynamic> _$DetailedLocationToJson(DetailedLocation instance) =>
    <String, dynamic>{
      'as': instance.as,
      'isp': instance.isp,
      'lat': instance.lat,
      'lon': instance.lon,
      'org': instance.org,
      'zip': instance.zip,
      'city': instance.city,
      'query': instance.query,
      'region': instance.region,
      'status': instance.status,
      'country': instance.country,
      'timezone': instance.timezone,
      'regionName': instance.regionName,
      'countryCode': instance.countryCode,
    };
