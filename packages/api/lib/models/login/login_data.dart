import 'package:api/api.dart';
import 'package:api/models/user/authenticated_user.dart';
import 'package:json_annotation/json_annotation.dart';

part 'login_data.g.dart';

@JsonSerializable()
class LoginData {
  final ProfileInfo user;
  final String token;
  final String refresh;
  @JsonKey(name: 'last_login')
  final String? lastLogin;

  const LoginData({
    required this.user,
    required this.token,
    required this.refresh,
    required this.lastLogin,
  });

  factory LoginData.fromJson(Map<String, dynamic>? json) =>
      _$LoginDataFromJson(json ?? {});
  Map<String, dynamic> toJson() => _$LoginDataToJson(this);
}
