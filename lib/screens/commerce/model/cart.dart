// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'dart:convert';

import 'product.dart';

class Cart {
  final int? user;
  final Product product;
  final int quantity;
  final int? totalPrice;

  Cart({
    required this.user,
    required this.product,
    required this.quantity,
    this.totalPrice,
  });

  Cart copyWith({
    int? user,
    Product? product,
    int? quantity,
    int? totalPrice,
  }) {
    return Cart(
      user: user ?? this.user,
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
      totalPrice: totalPrice ?? this.totalPrice,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'user': user,
      'product': product.toMap(),
      'quantity': quantity,
      'totalPrice': totalPrice,
    };
  }

  factory Cart.fromMap(Map<String, dynamic> map) {
    return Cart(
      user: map['user'] != null ? map['user'] as int : null,
      product: Product.fromMap(map['product'] as Map<String, dynamic>),
      quantity: map['quantity'] as int,
      totalPrice: map['totalPrice'] != null ? map['totalPrice'] as int : null,
    );
  }

  String toJson() => json.encode(toMap());
  factory Cart.fromJson(Map<String, dynamic> json) {
    final cart = Cart(
      user: json['user'] as int?,
      product: Product.fromMap(json['product'] as Map<String, dynamic>),
      quantity: json['quantity'] as int,
      totalPrice: json['total_price'] as int?,
    );
    // print(cart);
    return cart;
  }

  // factory Cart.fromJson(String source) {
  //   print("cart from json");
  //   return Cart.fromMap(json.decode(source) as Map<String, dynamic>);
  // }

  @override
  String toString() {
    return 'Cart(user: $user, product: $product, quantity: $quantity, totalPrice: $totalPrice)';
  }

  @override
  bool operator ==(covariant Cart other) {
    if (identical(this, other)) return true;

    return other.user == user &&
        other.product == product &&
        other.quantity == quantity &&
        other.totalPrice == totalPrice;
  }

  @override
  int get hashCode {
    return user.hashCode ^
        product.hashCode ^
        quantity.hashCode ^
        totalPrice.hashCode;
  }
}
