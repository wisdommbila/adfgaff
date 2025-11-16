class Store {
  final int id;
  final String owner;
  final String name;
  final String description;
  final String storeImage;

  Store({
    required this.id,
    required this.owner,
    required this.name,
    required this.description,
    required this.storeImage,
  });

  factory Store.fromJson(Map<String, dynamic> json) {
    return Store(
      id: json['id'],
      owner: json['owner'],
      name: json['name'],
      description: json['description'],
      storeImage: json['store_image'] ??
          '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'owner': owner,
      'name': name,
      'description': description,
      'store_image': storeImage,
    };
  }
}
