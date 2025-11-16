// ============================================
// FILE: additional_photo.dart
// ============================================
import 'package:json_annotation/json_annotation.dart';

part 'additional_photo.g.dart';

@JsonSerializable()
class AdditionalPhoto {
  final int id;
  final String image;
  @JsonKey(name: 'uploaded_at')
  final String uploadedAt;

  const AdditionalPhoto({
    required this.id,
    required this.image,
    required this.uploadedAt,
  });

  factory AdditionalPhoto.fromJson(Map<String, dynamic>? json) =>
      _$AdditionalPhotoFromJson(json ?? {});
  Map<String, dynamic> toJson() => _$AdditionalPhotoToJson(this);
}