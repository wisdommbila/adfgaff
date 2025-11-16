// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class Productplan {
  final int? id;
  final String name;
  final String duration;
  final double price;
  final String description;
  final String tag;

  Productplan({
    required this.id,
    required this.name,
    required this.duration,
    required this.price,
    required this.description,
    required this.tag,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'duration': duration,
      'price': price,
      'description': description,
      'tag': tag,
    };
  }

  factory Productplan.fromMap(Map<String, dynamic> map) {
    return Productplan(
      id: map['id'] != null ? map['id'] as int : null,
      name: map['name'] as String,
      duration: map['duration'] as String,
      price: map['price'] as double,
      description: map['description'] as String,
      tag: map['tag'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory Productplan.fromJson(String source) =>
      Productplan.fromMap(json.decode(source) as Map<String, dynamic>);
}
