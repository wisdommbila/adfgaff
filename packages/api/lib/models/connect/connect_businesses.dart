import 'package:api/models/business/business_account.dart';
import 'package:json_annotation/json_annotation.dart';

part 'connect_businesses.g.dart';

@JsonSerializable()
class ConnectBusinesses {
  final String message;
  final bool status;
  final List<BusinessAccount> data;

  const ConnectBusinesses({
    required this.message,
    required this.data,
    required this.status,
  });

  factory ConnectBusinesses.fromJson(Map<String, dynamic>? json) =>
      _$ConnectBusinessesFromJson(json ?? {});
  Map<String, dynamic> toJson() => _$ConnectBusinessesToJson(this);
}
