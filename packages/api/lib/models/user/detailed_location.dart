// ============================================
// FILE: detailed_location.dart
// ============================================
import 'package:json_annotation/json_annotation.dart';

part 'detailed_location.g.dart';

@JsonSerializable()
class DetailedLocation {
  final String? as;
  final String? isp;
  final double? lat;
  final double? lon;
  final String? org;
  final String? zip;
  final String? city;
  final String? query;
  final String? region;
  final String? status;
  final String? country;
  final String? timezone;
  @JsonKey(name: 'regionName')
  final String? regionName;
  @JsonKey(name: 'countryCode')
  final String? countryCode;

  const DetailedLocation({
    this.as,
    this.isp,
    this.lat,
    this.lon,
    this.org,
    this.zip,
    this.city,
    this.query,
    this.region,
    this.status,
    this.country,
    this.timezone,
    this.regionName,
    this.countryCode,
  });

  factory DetailedLocation.fromJson(Map<String, dynamic>? json) =>
      _$DetailedLocationFromJson(json ?? {});
  Map<String, dynamic> toJson() => _$DetailedLocationToJson(this);
}
