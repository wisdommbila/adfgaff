// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Location _$LocationFromJson(Map<String, dynamic> json) => Location(
      longitude: json['longitude'] as String?,
      latitude: json['latitude'] as String?,
      ipAddress: json['ip_address'] as String?,
      browser: json['browser'] as String?,
      device: json['device'] as String?,
      detailedLocation: json['detailed_location'] == null
          ? null
          : DetailedLocation.fromJson(
              json['detailed_location'] as Map<String, dynamic>?),
    );

Map<String, dynamic> _$LocationToJson(Location instance) => <String, dynamic>{
      'longitude': instance.longitude,
      'latitude': instance.latitude,
      'ip_address': instance.ipAddress,
      'browser': instance.browser,
      'device': instance.device,
      'detailed_location': instance.detailedLocation,
    };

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
