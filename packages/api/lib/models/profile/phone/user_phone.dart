// user_phone.dart
import 'package:api/api.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_phone.g.dart';

@JsonSerializable()
class UserPhone {
  final int? id;
  @JsonKey(name: 'phone_name')
  final String? phoneName;
  final String? category;
  @JsonKey(name: 'id_number')
  final String? idNumber;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
  final ProfileInfo? profile;

  UserPhone({
    this.id,
    this.phoneName,
    this.category,
    this.idNumber,
    this.createdAt,
    this.updatedAt,
    this.profile,
  });

  factory UserPhone.fromJson(Map<String, dynamic> json) =>
      _$UserPhoneFromJson(json);

  Map<String, dynamic> toJson() => _$UserPhoneToJson(this);
}
