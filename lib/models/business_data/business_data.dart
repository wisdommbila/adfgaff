import 'dart:convert';

import 'package:collection/collection.dart';

import 'availability.dart';
import 'user.dart';

class Business {
  final int? id;
  final User? user;
  final DateTime? updatedAt;
  final DateTime? createdAt;
  final String? businessName;
  final String? address;
  final List<String>? bizPhoneNumbers;
  final dynamic displayPicture;
  final dynamic coverImage;
  final String? category;
  final String? bio;
  final String? websiteLink;
  final bool? isVerified;
  final String? foundedOn;
  final int? profile;
  final Availability? availability;

  const Business({
    this.id,
    this.user,
    this.updatedAt,
    this.createdAt,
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
    this.profile,
    this.availability,
  });

  @override
  String toString() {
    return 'Business(id: $id, user: $user, updatedAt: $updatedAt, createdAt: $createdAt, businessName: $businessName, address: $address, bizPhoneNumbers: $bizPhoneNumbers, displayPicture: $displayPicture, coverImage: $coverImage, category: $category, bio: $bio, websiteLink: $websiteLink, isVerified: $isVerified, foundedOn: $foundedOn, profile: $profile, availability: $availability)';
  }

  factory Business.fromMap(Map<String, dynamic> data) => Business(
        id: data['id'] as int?,
        user: data['user'] == null
            ? null
            : User.fromMap(data['user'] as Map<String, dynamic>),
        updatedAt: data['updated_at'] == null
            ? null
            : DateTime.parse(data['updated_at'] as String),
        createdAt: data['created_at'] == null
            ? null
            : DateTime.parse(data['created_at'] as String),
        businessName: data['business_name'] as String?,
        address: data['address'] as String?,
        bizPhoneNumbers: (data['biz_phone_numbers'] as List<dynamic>)
            .map((element) => (element as String))
            .toList(),
        displayPicture: data['display_picture'] as dynamic,
        coverImage: data['cover_image'] as dynamic,
        category: data['category'] as String?,
        bio: data['bio'] as String?,
        websiteLink: data['website_link'] as String?,
        isVerified: data['is_verified'] as bool?,
        foundedOn: data['founded_on'] as String?,
        profile: data['profile'] as int?,
        availability: data['availability'] == null
            ? null
            : Availability.fromMap(
                data['availability'] as Map<String, dynamic>),
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'user': user?.toMap(),
        'updated_at': updatedAt?.toIso8601String(),
        'created_at': createdAt?.toIso8601String(),
        'business_name': businessName,
        'address': address,
        'biz_phone_numbers': bizPhoneNumbers,
        'display_picture': displayPicture,
        'cover_image': coverImage,
        'category': category,
        'bio': bio,
        'website_link': websiteLink,
        'is_verified': isVerified,
        'founded_on': foundedOn,
        'profile': profile,
        'availability': availability?.toMap(),
      };

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [Business].
  factory Business.fromJson(String data) {
    return Business.fromMap(json.decode(data) as Map<String, dynamic>);
  }

  /// `dart:convert`
  ///
  /// Converts [Business] to a JSON string.
  String toJson() => json.encode(toMap());

  Business copyWith({
    int? id,
    User? user,
    DateTime? updatedAt,
    DateTime? createdAt,
    String? businessName,
    String? address,
    List<String>? bizPhoneNumbers,
    dynamic displayPicture,
    dynamic coverImage,
    String? category,
    String? bio,
    String? websiteLink,
    bool? isVerified,
    String? foundedOn,
    int? profile,
    Availability? availability,
  }) {
    return Business(
      id: id ?? this.id,
      user: user ?? this.user,
      updatedAt: updatedAt ?? this.updatedAt,
      createdAt: createdAt ?? this.createdAt,
      businessName: businessName ?? this.businessName,
      address: address ?? this.address,
      bizPhoneNumbers: bizPhoneNumbers ?? this.bizPhoneNumbers,
      displayPicture: displayPicture ?? this.displayPicture,
      coverImage: coverImage ?? this.coverImage,
      category: category ?? this.category,
      bio: bio ?? this.bio,
      websiteLink: websiteLink ?? this.websiteLink,
      isVerified: isVerified ?? this.isVerified,
      foundedOn: foundedOn ?? this.foundedOn,
      profile: profile ?? this.profile,
      availability: availability ?? this.availability,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    if (other is! Business) return false;
    final mapEquals = const DeepCollectionEquality().equals;
    return mapEquals(other.toMap(), toMap());
  }

  @override
  int get hashCode =>
      id.hashCode ^
      user.hashCode ^
      updatedAt.hashCode ^
      createdAt.hashCode ^
      businessName.hashCode ^
      address.hashCode ^
      bizPhoneNumbers.hashCode ^
      displayPicture.hashCode ^
      coverImage.hashCode ^
      category.hashCode ^
      bio.hashCode ^
      websiteLink.hashCode ^
      isVerified.hashCode ^
      foundedOn.hashCode ^
      profile.hashCode ^
      availability.hashCode;
}
