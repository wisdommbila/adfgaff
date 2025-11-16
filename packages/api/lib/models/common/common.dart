import 'package:json_annotation/json_annotation.dart';

part 'common.g.dart';

@JsonSerializable()
class Common {
  final String message;
  @JsonKey(defaultValue: true)
  final bool status;

  Common({required this.message, required this.status});

  factory Common.fromJson(Map<String, dynamic>? json) =>
      _$CommonFromJson(json ?? {});
  Map<String, dynamic> toJson() => _$CommonToJson(this);
}
