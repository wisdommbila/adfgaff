import 'package:json_annotation/json_annotation.dart';

part 'artist.g.dart';

@JsonSerializable()
class Artist {
  @JsonKey(defaultValue: -1)
  final int id;
  @JsonKey(name: 'artist_name', defaultValue: '')
  final String artistName;
  @JsonKey(defaultValue: '')
  final String about;
  @JsonKey(name: 'brand_image', defaultValue: '')
  final String brandImage;
  @JsonKey(name: 'profile_picture', defaultValue: '')
  final String profilePicture;

  Artist({
    required this.id,
    required this.artistName,
    required this.about,
    required this.brandImage,
    required this.profilePicture,
  });

  factory Artist.fromJson(Map<String, dynamic> json) => _$ArtistFromJson(json);

  Map<String, dynamic> toJson() => _$ArtistToJson(this);
}
