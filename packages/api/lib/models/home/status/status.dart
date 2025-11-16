import 'package:json_annotation/json_annotation.dart';
import 'package:api/api.dart';

import '../post/files.dart';

part 'status.g.dart';

enum FileTypeX { image, video, unknown }

@JsonSerializable()
class Status {
  final int? id;
  final String? caption;
  final UserStatusModel? user;
  final List<TaggedUser>? taggedUsers;

  @JsonKey(name: 'file')
  final String? file;

  @JsonKey(name: 'created_at')
  final String? createdAt;

  /// New field for type (not coming from server, we’ll detect in BLoC)
  @JsonKey(ignore: true)
  final FileTypeX fileType;

  const Status({
    this.id,
    this.caption,
    this.taggedUsers,
    this.file,
    this.createdAt,
    this.user,
    this.fileType = FileTypeX.unknown,
  });

  factory Status.fromJson(Map<String, dynamic> json) => _$StatusFromJson(json);
  Map<String, dynamic> toJson() => _$StatusToJson(this);

  /// helper copyWith (needed because we’ll assign fileType later in BLoC)
  Status copyWith({
    int? id,
    String? caption,
    UserStatusModel? user,
    List<TaggedUser>? taggedUsers,
    String? file,
    String? createdAt,
    FileTypeX? fileType,
  }) {
    return Status(
      id: id ?? this.id,
      caption: caption ?? this.caption,
      user: user ?? this.user,
      taggedUsers: taggedUsers ?? this.taggedUsers,
      file: file ?? this.file,
      createdAt: createdAt ?? this.createdAt,
      fileType: fileType ?? this.fileType,
    );
  }
}
