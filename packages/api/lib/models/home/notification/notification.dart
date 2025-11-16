import 'package:json_annotation/json_annotation.dart';

part 'notification.g.dart';

@JsonSerializable()
class Notification{
  final int id;
  @JsonKey(name: 'updated_at')
  final DateTime updatedAt;
  @JsonKey(name: 'created_at')
  final DateTime createdAt;
  @JsonKey(name: 'action')
  final String? action;
  @JsonKey(name: 'content')
  final String? content;
  @JsonKey(name: 'is_seen')
  final bool isSeen;

  Notification({
    required this.id,
    required this.updatedAt,
    required this.createdAt,
    this.action,
    this.content,
    required this.isSeen,
  });

  factory Notification.fromJson(Map<String, dynamic> json) =>
      _$NotificationFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationToJson(this);
}
