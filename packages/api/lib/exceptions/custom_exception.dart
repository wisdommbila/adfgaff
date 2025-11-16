import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';

class CustomException implements Exception {
  final String message;
  final bool status;

  const CustomException({required this.status, required this.message});

  factory CustomException.fromJson(Map<String, dynamic> json) =>
      CustomException(
        status: json['success'] ?? false,
        message: json['message'] as String,
      );
  @override
  String toString() {
    return '{"message": "$message", "success": "$status"}';
  }
}

CustomException error(DioException e) {
  if (e.type == DioExceptionType.connectionTimeout ||
      e.type == DioExceptionType.receiveTimeout) {
    debugPrint(e.type.toString());
    return const CustomException(
      message: 'Connection timeout',
      status: false,
    );
  } else if (e.response?.data is Map) {
    return CustomException.fromJson(e.response?.data);
  } else {
    return CustomException(
      status: false,
      message: e.response?.statusMessage ?? '',
    );
  }
}
