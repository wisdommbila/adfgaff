// song_response.dart
import 'package:json_annotation/json_annotation.dart';
import 'song.dart';

part 'song_response.g.dart';

@JsonSerializable()
class SongResponse {
  final String message;
  final bool status;
  final Song data;

  SongResponse({
    required this.message,
    required this.status,
    required this.data,
  });

  factory SongResponse.fromJson(Map<String, dynamic> json) =>
      _$SongResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SongResponseToJson(this);
}
