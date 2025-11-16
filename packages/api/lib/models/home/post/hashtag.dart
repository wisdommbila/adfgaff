import 'package:json_annotation/json_annotation.dart';

part 'hashtag.g.dart';

@JsonSerializable()
class Hashtag {
  final String name;

  Hashtag({required this.name});

  factory Hashtag.fromJson(Map<String, dynamic> json) => _$HashtagFromJson(json);

  Map<String, dynamic> toJson() => _$HashtagToJson(this);
}
