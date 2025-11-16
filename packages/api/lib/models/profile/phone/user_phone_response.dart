// user_phone_response.dart
import 'package:json_annotation/json_annotation.dart';
import 'user_phone.dart';

part 'user_phone_response.g.dart';

@JsonSerializable()
class UserPhoneResponse {
  final String message;
  final bool status;
  final UserPhone data;

  UserPhoneResponse({
    required this.message,
    required this.status,
    required this.data,
  });

  factory UserPhoneResponse.fromJson(Map<String, dynamic> json) =>
      _$UserPhoneResponseFromJson(json);

  Map<String, dynamic> toJson() => _$UserPhoneResponseToJson(this);
}
