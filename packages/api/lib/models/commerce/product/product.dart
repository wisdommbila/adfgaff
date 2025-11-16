class Product {
  final int id;
  final String name;
  final String description;
  final double price;
  final int inventory;
  final String productImage;
  final int category;
  final List<String> subImages;
  final List<Variation> variations;
  final int user;
  final String location;
  final bool sold;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.inventory,
    required this.productImage,
    required this.category,
    required this.subImages,
    required this.variations,
    required this.user,
    required this.location,
    required this.sold,
  });

  @override
  String toString() {
    return 'Product(id: $id, name: $name, description: $description, price: $price, inventory: $inventory, productImage: $productImage, category: $category, subImage: $subImages, variation: $variations, user: $user, location: $location, sold: $sold)';
  }

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      inventory: json['inventory'] ?? 0,
      productImage: json['product_image'] ?? '',
      category: json['category'] ?? 0,
      subImages: List<String>.from(json['sub_images'] ?? []),
      variations: List<Variation>.from(
          json['variations']?.map((x) => Variation.fromJson(x)) ?? []),
      user: json['user'] ?? 0,
      location: json['location'] ?? '',
      sold: json['sold'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'inventory': inventory,
      'product_image': productImage,
      'category': category,
      'sub_images': List<dynamic>.from(subImages.map((x) => x)),
      'variations': List<dynamic>.from(variations.map((x) => x.toJson())),
      'user': user,
      'location': location,
      'sold': sold,
    };
  }
}

class Variation {
  final int id;
  final String? size;
  final String? color;
  final String? weight;

  Variation({
    required this.id,
    this.size,
    this.color,
    this.weight,
  });

  factory Variation.fromJson(Map<String, dynamic> json) {
    return Variation(
      id: json['id'] ?? 0,
      size: json['size'],
      color: json['color'],
      weight: json['weight'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'size': size,
      'color': color,
      'weight': weight,
    };
  }
}





