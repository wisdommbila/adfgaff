import 'package:json_annotation/json_annotation.dart';
import 'business_day_availability.dart';
import 'user_register_only.dart';

part 'business_account.g.dart'; // Generated file

@JsonSerializable()
class BusinessAccount {
  final int? id;
  final BusinessDayAvailability? availability;
  final UserRegisterOnly? user;
  @JsonKey(name: 'business_name')
  final String? businessName;
  final String? address;
  @JsonKey(name: 'biz_phone_numbers')
  final List<String>? bizPhoneNumbers;
  @JsonKey(name: 'display_picture')
  final String? displayPicture;
  @JsonKey(name: 'cover_image')
  final String? coverImage;
  final String? category;
  final String? bio;
  @JsonKey(name: 'website_link')
  final String? websiteLink;
  @JsonKey(name: 'is_verified')
  final bool? isVerified;
  @JsonKey(name: 'founded_on')
  final String? foundedOn;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
  final int? profile;

  BusinessAccount({
    this.id,
    this.availability,
    this.user,
    this.businessName,
    this.address,
    this.bizPhoneNumbers,
    this.displayPicture,
    this.coverImage,
    this.category,
    this.bio,
    this.websiteLink,
    this.isVerified,
    this.foundedOn,
    this.createdAt,
    this.updatedAt,
    this.profile,
  });

  factory BusinessAccount.fromJson(Map<String, dynamic> json) =>
      _$BusinessAccountFromJson(json);

  Map<String, dynamic> toJson() => _$BusinessAccountToJson(this);
}
