import 'package:api/models/home/musics/artist.dart';
import 'package:api/models/home/musics/category.dart';
import 'package:json_annotation/json_annotation.dart';

part 'music.g.dart';

@JsonSerializable()
class Music {
  final int id;
  final int? categoryId;
  final String title;
  @JsonKey(name: 'cover_image')
  final String? coverImage;
  @JsonKey(name: 'audio_file')
  final String? audioFile;
  @JsonKey(name: 'uploaded_at')
  final String uploadedAt;
  final Artist artist;
  final Category category;
  @JsonKey(defaultValue: 0)
  final int? likes;
  @JsonKey(defaultValue: 0)
  final int? downloads;
  @JsonKey(defaultValue: 0)
  final int? plays;

  Music({
    required this.id,
    required this.categoryId,
    required this.title,
    this.coverImage,
    this.audioFile,
    required this.uploadedAt,
    required this.artist,
    required this.category,
    this.likes,
    this.downloads,
    this.plays,
  });

  factory Music.fromJson(Map<String, dynamic> json) => _$MusicFromJson(json);

  Map<String, dynamic> toJson() => _$MusicToJson(this);
}
