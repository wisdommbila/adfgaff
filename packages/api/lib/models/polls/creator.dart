import 'package:json_annotation/json_annotation.dart';

part 'creator.g.dart';

@JsonSerializable()
class Creator {
  @JsonKey(defaultValue: 0)
  final int id;
  @JsonKey(name: 'first_name', defaultValue: '')
  final String firstName;
  @JsonKey(name: 'last_name', defaultValue: '')
  final String lastName;
  @JsonKey(defaultValue: '')
  final String username;
  @JsonKey(defaultValue: '')
  final String email;
  @JsonKey(name: 'phone_number', defaultValue: '')
  final String phoneNumber;
  @JsonKey(name: 'profile_picture', defaultValue: '')
  final String profilePicture;

  Creator(
      {required this.id,
      required this.firstName,
      required this.lastName,
      required this.username,
      required this.email,
      required this.phoneNumber,
      required this.profilePicture,
      });

  factory Creator.fromJson(Map<String, dynamic>? json) =>
      _$CreatorFromJson(json ?? {});
  Map<String, dynamic> toJson() => _$CreatorToJson(this);
}
