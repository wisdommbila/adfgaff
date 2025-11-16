import 'package:api/models/connect/connect_user.dart';
import 'package:api/models/user/user.dart';
import 'package:json_annotation/json_annotation.dart';

part 'connect_users.g.dart';

@JsonSerializable()
class ConnectUsers {
  final bool status;
  final List<ConnectUser> results;

  const ConnectUsers({
    required this.results,
    required this.status,
  });

  factory ConnectUsers.fromJson(Map<String, dynamic>? json) =>
      _$ConnectUsersFromJson(json ?? {});
  Map<String, dynamic> toJson() => _$ConnectUsersToJson(this);
}
