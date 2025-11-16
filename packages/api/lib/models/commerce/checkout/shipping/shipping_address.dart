import 'dart:convert';

class ShippingAddress {
  final String address;
  final String city;
  final String postalCode;
  final String country;

  ShippingAddress({
    required this.address,
    required this.city,
    required this.postalCode,
    required this.country,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': address,
      'city': city,
      'postal_code': postalCode,
      'country': country,
    };
  }

  factory ShippingAddress.fromMap(Map<String, dynamic> map) {
    return ShippingAddress(
      address: map['address'] as String,
      city: map['city'] as String,
      postalCode: map['postal_code'] as String,
      country: map['country'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory ShippingAddress.fromJson(String source) =>
      ShippingAddress.fromMap(json.decode(source) as Map<String, dynamic>);
}
