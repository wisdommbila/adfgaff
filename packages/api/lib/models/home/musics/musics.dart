import 'package:json_annotation/json_annotation.dart';

import 'music.dart';

part 'musics.g.dart';

@JsonSerializable()
class Musics {
  final bool status;
  final String message;
  final List<Music> data;

  Musics({required this.status, required this.message, required this.data});

  factory Musics.fromJson(Map<String, dynamic> json) => _$MusicsFromJson(json);

  Map<String, dynamic> toJson() => _$MusicsToJson(this);


}
