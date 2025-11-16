import 'package:api/models/home/status/status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'status_response.g.dart';

@JsonSerializable()
class StatusResponse {
  final String message;
  final bool status;
  @JsonKey(fromJson: statusResponseFromJson)
  final List<Status> data;

  StatusResponse({
    required this.message,
    required this.status,
    required this.data,
  });

  factory StatusResponse.fromJson(Map<String, dynamic> json) =>
      _$StatusResponseFromJson(json);
  Map<String, dynamic> toJson() => _$StatusResponseToJson(this);
}

List<Status> statusResponseFromJson(Map<String, dynamic> data) {
  List<Status> statuses = [];
  List statusData = data['status'];
  for (var value in statusData) {
    statuses.add(Status.fromJson(value));
  }
  return statuses;
}

// Status statusFromJson(Map<String, dynamic> data) {
//   return Status.fromJson(data['status']);
// }
