import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:twogeda/models/business_data/business_data.dart';
import 'api_config.dart';

class BusinessDirectoryApiServices {
  final String baseUrl = "${ApiConfig.baseUrl}/api";

  Future<List<Business>> getBusinesses(String authToken) async {
    final response = await http.get(
      Uri.parse('$baseUrl/business/'),
      headers: {
        'Authorization': 'Bearer $authToken',
        'Content-Type': 'application/json',
      },
    );

    if (kDebugMode) {
      print(response.statusCode);
    }
    if (kDebugMode) {
      print(response.body);
    }

    if (response.statusCode == 200) {
      final Map<String, dynamic> res =
          (json.decode(response.body) as Map<String, dynamic>);
      List<Business> businesses = (res['data'] as List)
          .map(
            (json) => Business.fromMap(json as Map<String, dynamic>),
          )
          .toList();
      return businesses;
    } else {
      throw Exception('Failed to load businesses');
    }
  }
}
