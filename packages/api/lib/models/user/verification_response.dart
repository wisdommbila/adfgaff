import 'package:json_annotation/json_annotation.dart';

part 'verification_response.g.dart';

@JsonSerializable()
class VerificationResponse {
  final String message;
  final bool status;
  final VerificationData data;

  VerificationResponse({
    required this.message,
    required this.status,
    required this.data,
  });

  factory VerificationResponse.fromJson(Map<String, dynamic> json) =>
      _$VerificationResponseFromJson(json);

  Map<String, dynamic> toJson() => _$VerificationResponseToJson(this);
}

@JsonSerializable()
class VerificationData {
  final int id;

  @JsonKey(name: 'updated_at')
  final DateTime updatedAt;

  @JsonKey(name: 'created_at')
  final DateTime createdAt;

  @JsonKey(name: 'legal_name')
  final String legalName;

  final String work;
  final String link1;
  final String link2;
  final String link3;

  @JsonKey(name: 'is_completed')
  final bool isCompleted;

  @JsonKey(name: 'id_image')
  final String idImage;

  VerificationData({
    required this.id,
    required this.updatedAt,
    required this.createdAt,
    required this.legalName,
    required this.work,
    required this.link1,
    required this.link2,
    required this.link3,
    required this.isCompleted,
    required this.idImage,
  });

  factory VerificationData.fromJson(Map<String, dynamic> json) =>
      _$VerificationDataFromJson(json);

  Map<String, dynamic> toJson() => _$VerificationDataToJson(this);
}
