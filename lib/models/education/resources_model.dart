class Resource {
  final String name;
  final String? description;
  final String url;
  final String image;

  Resource({
    required this.name,
    required this.image,
    required this.url,
    this.description,
  });
}
