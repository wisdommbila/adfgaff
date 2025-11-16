import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../../../../APIServices/api_config.dart';
import '../../../../models/ticket.dart';
import '../../../auth/token_manager.dart';

const String baseUrl = ApiConfig.baseUrl;
String? authToken;

Future<List<Event>> getWeeklyEvents() async {
  final authToken = await TokenManager().getToken();
  print("authToken: $authToken");

  final response = await http.get(
    Uri.parse('$baseUrl/ticket/weekly-event'),
    headers: {
      'Authorization': 'Token $authToken',
      'Content-Type': 'application/json',
    },
  );

  if (kDebugMode) {
    print(response.statusCode);
    print(response.body);
  }

  if (response.statusCode == 200) {
    final List<dynamic> data = json.decode(response.body);

    List<Event> events = data.map((json) => Event.fromJson(json)).toList();

    return events;
  } else {
    throw Exception('Failed to load Events');
  }
}
