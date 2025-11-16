// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:api/models/commerce/checkout/shipping/shipping_address.dart';

import '../orderitem/orderitem.dart';

class Order {
  final int id;
  final int user;
  final double total;
  final String createAt;
  final bool status;
  final List<OrderItem> orderItem;
  final ShippingAddress shippingAddress;
  final String paymentMethod;
  final double shippingFee;

  Order({
    required this.id,
    required this.user,
    required this.total,
    required this.createAt,
    required this.status,
    required this.orderItem,
    required this.shippingAddress,
    required this.paymentMethod,
    required this.shippingFee,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'user': user,
      'total': total,
      'create_at': createAt,
      'status': status,
      'order_item': orderItem.map((x) => x.toMap()).toList(),
      'shipping_address': shippingAddress.toMap(),
      'payment_method': paymentMethod,
      'shipping_fee': shippingFee,
    };
  }

  factory Order.fromMap(Map<String, dynamic> map) {
    return Order(
      id: map['id'] as int,
      user: map['user'] as int,
      total: map['total'] as double,
      createAt: map['create_at'] as String,
      status: map['status'] as bool,
      orderItem: List<OrderItem>.from(
        (map['order_item'] as List<int>).map<OrderItem>(
          (x) => OrderItem.fromMap(x as Map<String, dynamic>),
        ),
      ),
      shippingAddress: ShippingAddress.fromMap(
          map['shipping_address'] as Map<String, dynamic>),
      paymentMethod: map['payment_method'] as String,
      shippingFee: map['shipping_fee'] as double,
    );
  }

  String toJson() => json.encode(toMap());

  factory Order.fromJson(String source) =>
      Order.fromMap(json.decode(source) as Map<String, dynamic>);
}
