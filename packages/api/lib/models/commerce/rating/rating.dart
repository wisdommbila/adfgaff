// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class Rating {
  final int user;
  final int product;
  final int rating;
  final String review;

  Rating({
    required this.user,
    required this.product,
    required this.rating,
    required this.review,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'user': user,
      'product': product,
      'rating': rating,
      'review': review,
    };
  }

  factory Rating.fromMap(Map<String, dynamic> map) {
    return Rating(
      user: map['user'] as int,
      product: map['product'] as int,
      rating: map['rating'] as int,
      review: map['review'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory Rating.fromJson(String source) =>
      Rating.fromMap(json.decode(source) as Map<String, dynamic>);
}
