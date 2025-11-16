import 'package:api/models/business/business_account.dart';
import 'package:json_annotation/json_annotation.dart';

part 'connect_business.g.dart';

@JsonSerializable()
class ConnectBusiness {
  final String message;
  final bool status;
  final List<BusinessAccount> data;

  const ConnectBusiness({
    required this.message,
    required this.data,
    required this.status,
  });

  factory ConnectBusiness.fromJson(Map<String, dynamic>? json) =>
      _$ConnectBusinessFromJson(json ?? {});
  Map<String, dynamic> toJson() => _$ConnectBusinessToJson(this);
}
