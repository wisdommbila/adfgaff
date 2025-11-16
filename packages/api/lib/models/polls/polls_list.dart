import 'package:api/api.dart';
import 'package:json_annotation/json_annotation.dart';

part 'polls_list.g.dart';

@JsonSerializable()
class PollsList {
  final String message;
  final bool status;
  final List<Polls> data;

  PollsList({required this.message, required this.status, required this.data});

  factory PollsList.fromJson(Map<String, dynamic>? json) =>
      _$PollsListFromJson(json ?? {});
  Map<String, dynamic> toJson() => _$PollsListToJson(this);
}
