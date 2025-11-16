import 'package:api/models/polls/polls.dart';
import 'package:json_annotation/json_annotation.dart';

part 'poll_response.g.dart';

@JsonSerializable()
class PollResponse {
  final String message;
  final bool status;
  final Polls? data;

  PollResponse({required this.message, required this.status, required this.data});

  factory PollResponse.fromJson(Map<String, dynamic>? json) =>
      _$PollResponseFromJson(json ?? {});
  Map<String, dynamic> toJson() => _$PollResponseToJson(this);
}
