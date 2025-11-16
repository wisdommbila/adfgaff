import 'package:json_annotation/json_annotation.dart';

part 'files.g.dart';

@JsonSerializable(explicitToJson: true)
class Files {
  @JsonKey(defaultValue: 0, name: 'post_id')
  final int postId;
  @JsonKey(defaultValue: 0, name: 'file_id')
  final int fileId;
  //@JsonKey(fromJson: fileFromJson)
  final String file;
  @JsonKey(name: 'file_type', defaultValue: '')
  final String fileType;
  @JsonKey(name: 'file_format_type', defaultValue: '')
  final String fileFormatType;

  Files({
    required this.postId,
    required this.fileId,
    required this.file,
    required this.fileType,
    required this.fileFormatType,
  });

  factory Files.fromJson(Map<String, dynamic> json) => _$FilesFromJson(json);

  Map<String, dynamic> toJson() => _$FilesToJson(this);
}

// fileFromJson (String? data){
//   if(data != null) {
//     return 'https://i.2geda.net$data';
//   } else {
//     return null;
//   }
// }
