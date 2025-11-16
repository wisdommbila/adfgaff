// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'business_account.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BusinessAccount _$BusinessAccountFromJson(Map<String, dynamic> json) =>
    BusinessAccount(
      id: (json['id'] as num?)?.toInt(),
      availability: json['availability'] == null
          ? null
          : BusinessDayAvailability.fromJson(
              json['availability'] as Map<String, dynamic>),
      user: json['user'] == null
          ? null
          : UserRegisterOnly.fromJson(json['user'] as Map<String, dynamic>),
      businessName: json['business_name'] as String?,
      address: json['address'] as String?,
      bizPhoneNumbers: (json['biz_phone_numbers'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      displayPicture: json['display_picture'] as String?,
      coverImage: json['cover_image'] as String?,
      category: json['category'] as String?,
      bio: json['bio'] as String?,
      websiteLink: json['website_link'] as String?,
      isVerified: json['is_verified'] as bool?,
      foundedOn: json['founded_on'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
      profile: (json['profile'] as num?)?.toInt(),
    );

Map<String, dynamic> _$BusinessAccountToJson(BusinessAccount instance) =>
    <String, dynamic>{
      'id': instance.id,
      'availability': instance.availability,
      'user': instance.user,
      'business_name': instance.businessName,
      'address': instance.address,
      'biz_phone_numbers': instance.bizPhoneNumbers,
      'display_picture': instance.displayPicture,
      'cover_image': instance.coverImage,
      'category': instance.category,
      'bio': instance.bio,
      'website_link': instance.websiteLink,
      'is_verified': instance.isVerified,
      'founded_on': instance.foundedOn,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'profile': instance.profile,
    };
