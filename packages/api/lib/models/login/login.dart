import 'package:api/models/login/login_data.dart';
import 'package:json_annotation/json_annotation.dart';

part 'login.g.dart';

@JsonSerializable()
class Login {
  final String message;
  final bool status;
  final LoginData data;

  const Login({required this.data, required this.message, required this.status,});

  factory Login.fromJson(Map<String, dynamic>? json) =>
      _$LoginFromJson(json ?? {});
  Map<String, dynamic> toJson() => _$LoginToJson(this);
}
