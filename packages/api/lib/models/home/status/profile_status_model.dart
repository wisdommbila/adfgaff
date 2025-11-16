import 'package:json_annotation/json_annotation.dart';

part 'profile_status_model.g.dart';

@JsonSerializable()
class ProfileStatusModel {
  @JsonKey(name: 'profile_picture')
  final String? profilePicture;

  @JsonKey(name: 'cover_image')
  final String? coverImage;

  @JsonKey(name: 'already_stick')
  final bool? alreadyStick;

  @JsonKey(name: 'already_sticking')
  final bool? alreadySticking;

  ProfileStatusModel({
    this.profilePicture,
    this.coverImage,
    this.alreadyStick,
    this.alreadySticking,
  });

  factory ProfileStatusModel.fromJson(Map<String, dynamic> json) =>
      _$ProfileStatusModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProfileStatusModelToJson(this);
}
