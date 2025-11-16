import 'dart:convert';

class ProductSubImage {
  final int? id;
  final String? image;

  ProductSubImage({
    this.id,
    this.image,
  });

  ProductSubImage copyWith({
    int? id,
    String? image,
  }) {
    return ProductSubImage(
      id: id ?? this.id,
      image: image ?? this.image,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'image': image,
    };
  }

  factory ProductSubImage.fromMap(Map<String, dynamic> map) {
    return ProductSubImage(
      id: map['id'] != null ? map['id'] as int : null,
      image: map['image'] != null ? map['image'] as String : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory ProductSubImage.fromJson(String source) => ProductSubImage.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'ProductSubImage(id: $id, image: $image)';

  @override
  bool operator ==(covariant ProductSubImage other) {
    if (identical(this, other)) return true;
  
    return 
      other.id == id &&
      other.image == image;
  }

  @override
  int get hashCode => id.hashCode ^ image.hashCode;
}
