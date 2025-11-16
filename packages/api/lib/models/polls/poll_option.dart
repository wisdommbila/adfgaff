import 'package:json_annotation/json_annotation.dart';

import '../user/profile_info.dart';

part 'poll_option.g.dart';

@JsonSerializable()
class PollOption {
  final int id;
  @JsonKey(defaultValue: '')
  final String content;
  @JsonKey(defaultValue: 0)
  int votes;
  @JsonKey(defaultValue: [])
  List<ProfileInfo>? voters;

  PollOption({
    this.voters,
    required this.id,
    required this.content,
    required this.votes,
  });

  factory PollOption.fromJson(Map<String, dynamic>? json) =>
      _$PollOptionFromJson(json ?? {});
  Map<String, dynamic> toJson() => _$PollOptionToJson(this);
}
