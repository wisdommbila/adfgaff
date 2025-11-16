import 'package:json_annotation/json_annotation.dart';

part 'user_address.g.dart';

@JsonSerializable()
class   UserAddress {
  @JsonKey(defaultValue: 0)
  final int id;
  @JsonKey(defaultValue: '')
  final String country;
  @JsonKey(defaultValue: '')
  final String state;
  @JsonKey(defaultValue: '')
  final String city;
  @JsonKey(name: 'street_address', defaultValue: '')
  final String streetAddress;
  @JsonKey(name: 'zip_code', defaultValue: '')
  final String zipCode;
  @JsonKey(name: 'created_at', defaultValue: '')
  final String createdAt;
  @JsonKey(name: 'updated_at', defaultValue: '')
  final String updatedAt;

  UserAddress(
      {required this.id,
      required this.country,
      required this.state,
      required this.city,
      required this.streetAddress,
      required this.zipCode,
      required this.createdAt,
      required this.updatedAt});

  factory UserAddress.fromJson(Map<String, dynamic>? json) =>
      _$UserAddressFromJson(json ?? {});
  Map<String, dynamic> toJson() => _$UserAddressToJson(this);
}

getAddressFromJson(Map<String, dynamic> address) {
  // if(address.containsKey('addresses')){
  //   final List userAddresses = address['addresses'] ?? [];
  //   if(userAddresses.isNotEmpty) {
  //     return UserAddress.fromJson(userAddresses[0]);
  //   } else {
  //     return UserAddress.fromJson({});
  //   }
  // } else {
    return
      UserAddress.fromJson(address);
  // }
}
