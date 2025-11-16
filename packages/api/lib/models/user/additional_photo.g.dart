// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'additional_photo.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdditionalPhoto _$AdditionalPhotoFromJson(Map<String, dynamic> json) =>
    AdditionalPhoto(
      id: (json['id'] as num).toInt(),
      image: json['image'] as String,
      uploadedAt: json['uploaded_at'] as String,
    );

Map<String, dynamic> _$AdditionalPhotoToJson(AdditionalPhoto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'image': instance.image,
      'uploaded_at': instance.uploadedAt,
    };
