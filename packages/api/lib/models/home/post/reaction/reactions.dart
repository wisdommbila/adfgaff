import 'package:api/models/home/post/reaction/reactions_data.dart';
import 'package:json_annotation/json_annotation.dart';

part 'reactions.g.dart';

@JsonSerializable()
class Reactions {
  final String message;
  final bool status;
  final ReactionsData data;


  factory Reactions.fromJson(Map<String, dynamic> json) => _$ReactionsFromJson(json);

  Reactions({required this.message, required this.status, required this.data});

  Map<String, dynamic> toJson() => _$ReactionsToJson(this);
}
