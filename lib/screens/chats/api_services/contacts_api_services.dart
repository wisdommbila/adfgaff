import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:twogeda/screens/chats/models/contact.dart';
import '../../../APIServices/api_config.dart';

class ContactsApiServices {
  final String baseUrl = "${ApiConfig.baseUrl}/api";

  // conversations
  Future<List<Contact>> loadContacts(String authToken) async {
    print( Uri.parse('$baseUrl/account/profiles/'));
    final response = await http.get(
      Uri.parse('$baseUrl/account/profiles/'),
      headers: {
        'Authorization': 'Bearer $authToken',
        'Content-Type': 'application/json',
      },
    );

    if (kDebugMode) {
      print(response.statusCode);
      print(response.body);
    }

    if (response.statusCode == 200) {
      final Map<String, dynamic> res =
          (json.decode(response.body) as Map<String, dynamic>);
      List<Contact> contacts = (res['data'] as List)
          .map(
            (json) => Contact.fromMap((json as Map<String, dynamic>)['user']),
          )
          .toList();
      return contacts;
    } else {
      if (kDebugMode) print("error getting contacts");
      throw Exception('Failed to load contacts');
    }
  }
}
