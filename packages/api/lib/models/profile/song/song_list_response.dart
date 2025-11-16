// song_list_response.dart
import 'package:json_annotation/json_annotation.dart';
import 'song.dart';

part 'song_list_response.g.dart';

@JsonSerializable()
class SongListResponse {
  final String message;
  final bool status;
  final List<Song> data;

  SongListResponse({
    required this.message,
    required this.status,
    required this.data,
  });

  factory SongListResponse.fromJson(Map<String, dynamic> json) =>
      _$SongListResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SongListResponseToJson(this);
}
