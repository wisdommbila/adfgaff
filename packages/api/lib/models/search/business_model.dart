class Business {
  final int id;
  final String name;
  final String industry;
  final String logo;

  Business({
    required this.id,
    required this.name,
    required this.industry,
    required this.logo,
  });

  factory Business.fromJson(Map<String, dynamic> json) {
    return Business(
      id: json['id'],
      name: json['name'],
      industry: json['industry'],
      logo: json['logo'],
    );
  }
}
