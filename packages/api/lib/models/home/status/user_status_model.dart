import 'package:json_annotation/json_annotation.dart';
import 'profile_status_model.dart';

part 'user_status_model.g.dart';

@JsonSerializable(explicitToJson: true)
class UserStatusModel {
  @JsonKey(name: 'id')
  final int? id;

  @JsonKey(name: 'username')
  final String? username;

  @JsonKey(name: 'phone_number')
  final String? phoneNumber;

  @JsonKey(name: 'email')
  final String? email;

  @JsonKey(name: 'reffered_code')
  final String? referredCode;

  @JsonKey(name: 'is_verified')
  final bool? isVerified;

  @JsonKey(name: 'first_name')
  final String? firstName;

  @JsonKey(name: 'last_name')
  final String? lastName;

  @JsonKey(name: 'profile')
  final ProfileStatusModel? profile;

  UserStatusModel({
    this.id,
    this.username,
    this.phoneNumber,
    this.email,
    this.referredCode,
    this.isVerified,
    this.firstName,
    this.lastName,
    this.profile,
  });

  factory UserStatusModel.fromJson(Map<String, dynamic> json) =>
      _$UserStatusModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserStatusModelToJson(this);
}
