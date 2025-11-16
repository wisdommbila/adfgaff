import 'package:json_annotation/json_annotation.dart';

import 'user.dart';

part 'referral_model.g.dart';

@JsonSerializable()
class Referral {
  final int id;
  // final User user;
  @JsonKey(name: 'referral_code', defaultValue: '')
  final String referralCode;

  Referral({
    required this.id,
    // required this.user,re
    required this.referralCode,
  });

  factory Referral.fromJson(Map<String, dynamic> json) =>
      _$ReferralFromJson(json);

  Map<String, dynamic> toJson() => _$ReferralToJson(this);
}
