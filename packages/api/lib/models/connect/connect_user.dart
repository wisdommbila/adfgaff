import 'package:api/api.dart';
import 'package:json_annotation/json_annotation.dart';

import 'custom_user.dart';

part 'connect_user.g.dart';

@JsonSerializable()
class ConnectUser {
  final CustomUser user;
  final double distance;
  @JsonKey(defaultValue: [], fromJson: addressesFromJson, name: 'address')
  final List<UserAddress> addresses;

  ConnectUser({
    required this.user,
    required this.distance,
    required this.addresses,
  });

  factory ConnectUser.fromJson(Map<String, dynamic> json) =>
      _$ConnectUserFromJson(json);
  Map<String, dynamic> toJson() => _$ConnectUserToJson(this);
}

List<UserAddress> addressesFromJson(Map<String, dynamic> json) {
  List addresses = json['addresses'];
  return List.generate(
    addresses.length,
    (index) => UserAddress.fromJson(
      addresses[index],
    ),
  );
}
