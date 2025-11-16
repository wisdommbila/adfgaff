import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:twogeda/APIServices/api_config.dart';
import 'package:twogeda/screens/chats/models/plan.dart';

class ChatSubscriptionPlansApiServices {
  final String baseUrl = "${ApiConfig.baseUrl}/api";

  Future<List<Plan>> getPlans(String authToken) async {
    final url = Uri.parse('$baseUrl/plan/');
    final headers = {
      'Authorization': 'Bearer $authToken',
      'Content-Type': 'application/json',
    };

    if (kDebugMode) {
      print('[API Request] GET: $url');
      print('[API Request] Headers: $headers');
    }

    try {
      final response = await http.get(url, headers: headers);

      if (kDebugMode) {
        print('[API Response] Status: ${response.statusCode}');
        print('[API Response] Body: ${response.body}');
      }

      if (response.statusCode == 200) {
        final Map<String, dynamic> res =
            json.decode(response.body) as Map<String, dynamic>;
        List<Plan> plans =
            (res['data'] as List).map((json) => Plan.fromMap(json)).toList();
        return plans;
      } else {
        throw Exception('Failed to load plans');
      }
    } catch (error, stacktrace) {
      if (kDebugMode) {
        print('[API Error] GET: $url');
        print('Error: $error');
        print('Stacktrace: $stacktrace');
      }
      rethrow;
    }
  }
}
