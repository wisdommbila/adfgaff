import 'package:json_annotation/json_annotation.dart';

part 'paystack.g.dart';

@JsonSerializable()
class Paystack {
  @JsonKey(name: 'authorization_url')
  final String authorizationUrl;
  @JsonKey(name: 'access_code')
  final String accessCode;
  final String reference;

  Paystack({
    required this.authorizationUrl,
    required this.accessCode,
    required this.reference,
  });

  factory Paystack.fromJson(Map<String, dynamic>? json) =>
      _$PaystackFromJson(json ?? {});
  Map<String, dynamic> toJson() => _$PaystackToJson(this);
}
