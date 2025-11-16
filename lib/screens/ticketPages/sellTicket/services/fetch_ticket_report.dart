import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../../../APIServices/api_config.dart';
import '../../../../models/ticket.dart';
import '../../../auth/token_manager.dart';

const String baseUrl = ApiConfig.baseUrl;

Future<List<TicketReportData>> getTicketReport() async {
  final authToken = await TokenManager().getToken();
  final response = await http.get(
    Uri.parse('$baseUrl/ticket/report'),
    headers: {
      'Authorization': 'Token $authToken',
      'Content-Type': 'application/json',
    },
  );

  if (response.statusCode == 200) {
    final List<dynamic> data = json.decode(response.body);

    List<TicketReportData>? ticketDataList = data
        .map((json) => TicketReportData.fromJson(json))
        .cast<TicketReportData>()
        .toList();

    return ticketDataList;
  } else {
    throw Exception('Failed to load tickets report');
  }
}
