// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'artist.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Artist _$ArtistFromJson(Map<String, dynamic> json) => Artist(
      id: (json['id'] as num?)?.toInt() ?? -1,
      artistName: json['artist_name'] as String? ?? '',
      about: json['about'] as String? ?? '',
      brandImage: json['brand_image'] as String? ?? '',
      profilePicture: json['profile_picture'] as String? ?? '',
    );

Map<String, dynamic> _$ArtistToJson(Artist instance) => <String, dynamic>{
      'id': instance.id,
      'artist_name': instance.artistName,
      'about': instance.about,
      'brand_image': instance.brandImage,
      'profile_picture': instance.profilePicture,
    };
