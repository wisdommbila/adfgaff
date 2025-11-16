import 'file_model.dart';

class Post {
  final int id;
  final String title;
  final String content;
  final List<FileData> files;
  final DateTime createdAt;

  Post({
    required this.id,
    required this.title,
    required this.content,
    required this.files,
    required this.createdAt,
  });

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['id'],
      title: json['title'],
      content: json['content'],
      files: (json['files'] as List).map((e) => FileData.fromJson(e)).toList(),
      createdAt: DateTime.parse(json['created_at']),
    );
  }
}
