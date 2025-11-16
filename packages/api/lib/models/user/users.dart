import 'package:api/api.dart';
import 'package:json_annotation/json_annotation.dart';

part 'users.g.dart';

@JsonSerializable()
class Users {
  final String message;
  final bool status;
  final List<ProfileInfo> data;

  const Users({
    required this.message,
    required this.data,
    required this.status,
  });

  factory Users.fromJson(Map<String, dynamic>? json) =>
      _$UsersFromJson(json ?? {});
  Map<String, dynamic> toJson() => _$UsersToJson(this);
}
