class Job {
  final int id;
  final String position;
  final String company;
  final String location;
  final String description;
  final DateTime createdAt;

  Job({
    required this.id,
    required this.position,
    required this.company,
    required this.location,
    required this.description,
    required this.createdAt,
  });

  factory Job.fromJson(Map<String, dynamic> json) {
    return Job(
      id: json['id'],
      position: json['position'],
      company: json['company'],
      location: json['location'],
      description: json['description'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }
}
