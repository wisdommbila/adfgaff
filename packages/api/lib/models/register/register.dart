import 'package:api/models/user/authenticated_user.dart';
import 'package:json_annotation/json_annotation.dart';

part 'register.g.dart';

@JsonSerializable()
class Register {
  final String message;
  final bool status;
  // final AuthenticatedUser data;

  const Register({
    required this.message,
    // required this.data,
    required this.status,
  });

  factory Register.fromJson(Map<String, dynamic>? json) =>
      _$RegisterFromJson(json ?? {});
  Map<String, dynamic> toJson() => _$RegisterToJson(this);
}
