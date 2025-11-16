// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:api/models/commerce/product/product_sub_image.dart';
import 'package:flutter/foundation.dart';

import 'product_variation.dart';

class Product {
  final int? id;
  final String name;
  final String description;
  final double price;
  final int inventory;
  final String? productImage;
  final int category;
  final List<ProductSubImage>? subImages;
  final List<ProductVariation>? variations;
  final int user;
  final String location;
  final bool? sold;

  Product({
    this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.inventory,
    this.productImage,
    required this.category,
    this.subImages,
    this.variations,
    required this.user,
    required this.location,
    this.sold,
  });

  Product copyWith({
    int? id,
    String? name,
    String? description,
    double? price,
    int? inventory,
    String? productImage,
    int? category,
    List<ProductSubImage>? subImages,
    List<ProductVariation>? variations,
    int? user,
    String? location,
    bool? sold,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      inventory: inventory ?? this.inventory,
      productImage: productImage ?? this.productImage,
      category: category ?? this.category,
      subImages: subImages ?? this.subImages,
      variations: variations ?? this.variations,
      user: user ?? this.user,
      location: location ?? this.location,
      sold: sold ?? this.sold,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'inventory': inventory,
      'productImage': productImage,
      'category': category,
      'subImages': subImages!.map((x) => x.toMap()).toList(),
      'variations': variations!.map((x) => x.toMap()).toList(),
      'user': user,
      'location': location,
      'sold': sold,
    };
  }

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product.fromMap(json);
  }
  factory Product.fromMap(Map<String, dynamic> map) {
    try {
      return Product(
        id: map['id'] as int?,
        name: map['name'] as String,
        description: map['description'] as String,
        price: map['price'] as double,
        inventory: map['inventory'] as int,
        productImage: map['product_image'] as String?,
        category: map['category'] as int,
        subImages: (map['sub_images'] as List<dynamic>?)
            ?.map(
                (item) => ProductSubImage.fromMap(item as Map<String, dynamic>))
            .toList(),
        variations: (map['variations'] as List<dynamic>?)
            ?.map((item) =>
                ProductVariation.fromMap(item as Map<String, dynamic>))
            .toList(),
        user: map['user'] as int,
        location: map['location'] as String,
        sold: map['sold'] as bool?,
      );
    } catch (e) {
      print("Error in Product.fromMap: $e");

      // Handle the error according to your needs:
      // 1. Rethrow the exception
      // throw Exception("Failed to parse Product: $e");

      // 2. Return a default Product object
      return Product(
        id: null,
        name: '',
        description: '',
        price: 0.0,
        inventory: 0,
        productImage: null,
        category: 0,
        subImages: [],
        variations: [],
        user: 0,
        location: '',
        sold: null,
      );
    }
  }

  // factory Product.fromMap(Map<String, dynamic> map) {
  //   return Product(
  //     id: map['id'] != null ? map['id'] as int : null,
  //     name: map['name'] as String,
  //     description: map['description'] as String,
  //     price: map['price'] as double,
  //     inventory: map['inventory'] as int,
  //     productImage:
  //         map['productImage'] != null ? map['productImage'] as String : null,
  //     category: map['category'] as int,
  //     subImages: map['subImages'] != null
  //         ? List<ProductSubImage>.from(
  //             (map['subImages'] as List<int>).map<ProductSubImage?>(
  //               (x) => ProductSubImage.fromMap(x as Map<String, dynamic>),
  //             ),
  //           )
  //         : null,
  //     variations: map['variations'] != null
  //         ? List<ProductVariation>.from(
  //             (map['variations'] as List<int>).map<ProductVariation?>(
  //               (x) => ProductVariation.fromMap(x as Map<String, dynamic>),
  //             ),
  //           )
  //         : null,
  //     user: map['user'] as int,
  //     location: map['location'] as String,
  //     sold: map['sold'] != null ? map['sold'] as bool : null,
  //   );
  // }

  String toJson() => json.encode(toMap());

  // factory Product.fromJson(String source) =>
  //     Product.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'Product(id: $id, name: $name, description: $description, price: $price, inventory: $inventory, productImage: $productImage, category: $category, subImages: $subImages, variations: $variations, user: $user, location: $location, sold: $sold)';
  }

  @override
  bool operator ==(covariant Product other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.name == name &&
        other.description == description &&
        other.price == price &&
        other.inventory == inventory &&
        other.productImage == productImage &&
        other.category == category &&
        listEquals(other.subImages, subImages) &&
        listEquals(other.variations, variations) &&
        other.user == user &&
        other.location == location &&
        other.sold == sold;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        name.hashCode ^
        description.hashCode ^
        price.hashCode ^
        inventory.hashCode ^
        productImage.hashCode ^
        category.hashCode ^
        subImages.hashCode ^
        variations.hashCode ^
        user.hashCode ^
        location.hashCode ^
        sold.hashCode;
  }
}
