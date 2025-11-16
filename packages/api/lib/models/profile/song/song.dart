// song.dart
import 'package:json_annotation/json_annotation.dart';

part 'song.g.dart';

@JsonSerializable()
class Song {
  final int? id;
  @JsonKey(name: 'category_id')
  final int? categoryId;
  @JsonKey(name: 'title')
  final String? songTitle;
  @JsonKey(name: 'cover_image')
  final String? coverImage;
  @JsonKey(name: 'audio_file')
  final String? audioFile;
  @JsonKey(name: 'uploaded_at')
  final String? uploadedAt;
  final int? artist;
  final int? category;
  final List<int>? likes;
  final List<int>? downloads;
  final List<int>? plays;

  Song({
    this.id,
    this.categoryId,
    this.songTitle,
    this.coverImage,
    this.audioFile,
    this.uploadedAt,
    this.artist,
    this.category,
    this.likes,
    this.downloads,
    this.plays,
  });

  factory Song.fromJson(Map<String, dynamic> json) => _$SongFromJson(json);

  Map<String, dynamic> toJson() => _$SongToJson(this);
}
