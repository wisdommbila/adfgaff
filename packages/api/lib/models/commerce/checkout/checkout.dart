// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:api/models/commerce/checkout/shipping/shipping_address.dart';

class Checkout {
  final ShippingAddress shippingAddress;
  final String paymentMethod;
  final String shippingFee;

  Checkout({
    required this.shippingAddress,
    required this.paymentMethod,
    required this.shippingFee,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'shipping_address': shippingAddress.toMap(),
      'payment_method': paymentMethod,
      'shipping_fee': shippingFee,
    };
  }

  factory Checkout.fromMap(Map<String, dynamic> map) {
    return Checkout(
      shippingAddress: ShippingAddress.fromMap(
          map['shipping_address'] as Map<String, dynamic>),
      paymentMethod: map['payment_method'] as String,
      shippingFee: map['shipping_fee'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory Checkout.fromJson(String source) =>
      Checkout.fromMap(json.decode(source) as Map<String, dynamic>);
}
