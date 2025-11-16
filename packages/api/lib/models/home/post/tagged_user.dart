import 'package:json_annotation/json_annotation.dart';

part 'tagged_user.g.dart';

@JsonSerializable()
class TaggedUser {
  final int id;
  final String username;

  TaggedUser({required this.id, required this.username});

  factory TaggedUser.fromJson(Map<String, dynamic> json) => _$TaggedUserFromJson(json);

  Map<String, dynamic> toJson() => _$TaggedUserToJson(this);
}
