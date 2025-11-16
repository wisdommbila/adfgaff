// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'connect_profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ConnectProfile _$ConnectProfileFromJson(Map<String, dynamic> json) =>
    ConnectProfile(
      kids: json['kids'] as String?,
      causes: (json['causes'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
      zodiac: json['zodiac'] as String?,
      smoking: json['smoking'] as String?,
      drinking: json['drinking'] as String?,
      exercise: json['exercise'] as String?,
      education: json['education'] as String?,
      languages: (json['languages'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
      myInterests: (json['my_interests'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
      relationshipType: (json['relationship_type'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
      personalityTraits: (json['personality_traits'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
    );

Map<String, dynamic> _$ConnectProfileToJson(ConnectProfile instance) =>
    <String, dynamic>{
      'kids': instance.kids,
      'causes': instance.causes,
      'zodiac': instance.zodiac,
      'smoking': instance.smoking,
      'drinking': instance.drinking,
      'exercise': instance.exercise,
      'education': instance.education,
      'languages': instance.languages,
      'my_interests': instance.myInterests,
      'relationship_type': instance.relationshipType,
      'personality_traits': instance.personalityTraits,
    };
