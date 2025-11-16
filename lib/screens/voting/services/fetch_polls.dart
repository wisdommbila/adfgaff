import 'dart:convert';
import 'package:http/http.dart' as http;

import '../../../APIServices/api_config.dart';
import '../../../models/polls_model.dart';
import '../../auth/token_manager.dart';

const String baseUrl = ApiConfig.baseUrl;

Future<List<Poll>> getPolls() async {
  try {
    final authToken = await TokenManager().getToken(); // Await here
    print(authToken);

    final response = await http.get(
      Uri.parse('$baseUrl/poll/polls/'), // Update the endpoint as needed
      headers: {
        'Authorization': 'Token $authToken',
        'Content-Type': 'application/json',
      },
    );

    print(response.body);

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return data.map((item) => Poll.fromJson(item)).toList();
    } else {
      throw Exception('Failed to get polls');
    }
  } catch (e) {
    print('Exception: $e');
    throw Exception('Failed to get polls');
  }
}
