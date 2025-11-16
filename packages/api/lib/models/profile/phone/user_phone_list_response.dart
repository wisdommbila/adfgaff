// user_phone_list_response.dart
import 'package:json_annotation/json_annotation.dart';
import 'user_phone.dart';

part 'user_phone_list_response.g.dart';

@JsonSerializable()
class UserPhoneListResponse {
  final String message;
  final bool status;
  final List<UserPhone> data;

  UserPhoneListResponse({
    required this.message,
    required this.status,
    required this.data,
  });

  factory UserPhoneListResponse.fromJson(Map<String, dynamic> json) =>
      _$UserPhoneListResponseFromJson(json);

  Map<String, dynamic> toJson() => _$UserPhoneListResponseToJson(this);
}
