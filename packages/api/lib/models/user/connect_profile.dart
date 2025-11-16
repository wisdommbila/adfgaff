// ============================================
// FILE: connect_profile.dart
// ============================================
import 'package:json_annotation/json_annotation.dart';

part 'connect_profile.g.dart';

@JsonSerializable()
class ConnectProfile {
  final String? kids;
  @JsonKey(defaultValue: [])
  final List<String>? causes;
  final String? zodiac;
  final String? smoking;
  final String? drinking;
  final String? exercise;
  final String? education;
  @JsonKey(defaultValue: [])
  final List<String>? languages;
  @JsonKey(name: 'my_interests', defaultValue: [])
  final List<String>? myInterests;
  @JsonKey(name: 'relationship_type', defaultValue: [])
  final List<String>? relationshipType;
  @JsonKey(name: 'personality_traits', defaultValue: [])
  final List<String>? personalityTraits;

  const ConnectProfile({
    this.kids,
    this.causes,
    this.zodiac,
    this.smoking,
    this.drinking,
    this.exercise,
    this.education,
    this.languages,
    this.myInterests,
    this.relationshipType,
    this.personalityTraits,
  });

  factory ConnectProfile.fromJson(Map<String, dynamic>? json) =>
      _$ConnectProfileFromJson(json ?? {});
  Map<String, dynamic> toJson() => _$ConnectProfileToJson(this);
}