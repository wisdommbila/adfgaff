class Plan {
  int id;
  String name;
  int maxUsers;
  num price;

  Plan({
    required this.id,
    required this.name,
    required this.maxUsers,
    required this.price,
  });

  factory Plan.fromMap(Map<String, dynamic> data) => Plan(
        id: data['id'],
        name: data['name'],
        maxUsers: data['max_sers'],
        price: data['price'],
      );

  Map<String, dynamic> toMap() => {
        "id": id,
        "name": name,
        "maxUsers": maxUsers,
        "price": price,
      };
}
