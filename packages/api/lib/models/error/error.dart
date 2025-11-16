import 'package:json_annotation/json_annotation.dart';

part 'error.g.dart';

@JsonSerializable()
class Error {
  final String message;
  final bool status;

  Error({required this.message, required this.status});

  factory Error.fromJson(Map<String, dynamic>? json) =>
      _$ErrorFromJson(json ?? {});
  Map<String, dynamic> toJson() => _$ErrorToJson(this);
}
