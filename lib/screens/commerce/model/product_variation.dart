import 'dart:convert';

class ProductVariation {
  final int? id;
  final String? size;
  final String? color;
  final String? weight;

  ProductVariation({
    this.id,
    this.size,
    this.color,
    this.weight,
  });

  ProductVariation copyWith({
    int? id,
    String? size,
    String? color,
    String? weight,
  }) {
    return ProductVariation(
      id: id ?? this.id,
      size: size ?? this.size,
      color: color ?? this.color,
      weight: weight ?? this.weight,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'size': size,
      'color': color,
      'weight': weight,
    };
  }

  factory ProductVariation.fromMap(Map<String, dynamic> map) {
    return ProductVariation(
      id: map['id'] != null ? map['id'] as int : null,
      size: map['size'] != null ? map['size'] as String : null,
      color: map['color'] != null ? map['color'] as String : null,
      weight: map['weight'] != null ? map['weight'] as String : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory ProductVariation.fromJson(String source) => ProductVariation.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'ProductVariation(id: $id, size: $size, color: $color, weight: $weight)';
  }

  @override
  bool operator ==(covariant ProductVariation other) {
    if (identical(this, other)) return true;
  
    return 
      other.id == id &&
      other.size == size &&
      other.color == color &&
      other.weight == weight;
  }

  @override
  int get hashCode {
    return id.hashCode ^
      size.hashCode ^
      color.hashCode ^
      weight.hashCode;
  }
}
