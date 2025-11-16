class FileData {
  final String url;
  final String type;

  FileData({
    required this.url,
    required this.type,
  });

  factory FileData.fromJson(Map<String, dynamic> json) {
    return FileData(
      url: json['url'],
      type: json['type'],
    );
  }
}
