import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:twogeda/APIServices/api_config.dart';
import 'package:twogeda/screens/chats/models/message.dart';

class ChatMessagesApiServices {
  final String baseUrl = "${ApiConfig.baseUrl}/api";

  Future<List<ChatMessage>> getDirectMessages(String authToken) async {
    final url = Uri.parse('$baseUrl/chat/direct_messages/');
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
        List<ChatMessage> messages = (res['data'] as List)
            .map((json) => ChatMessage.fromMap(json))
            .toList();
        return messages;
      } else {
        throw Exception('Failed to load direct messages');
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

  Future<int> deleteMessageById(String authToken, int id) async {
    final url = Uri.parse('$baseUrl/chat/messages/$id/delete');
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

      return response.statusCode;
    } catch (error, stacktrace) {
      if (kDebugMode) {
        print('[API Error] GET: $url');
        print('Error: $error');
        print('Stacktrace: $stacktrace');
      }
      rethrow;
    }
  }

  Future<List<ChatMessage>> getPublicMessages(String authToken) async {
    final url = Uri.parse('$baseUrl/chat/public_messages/');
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
        final List<dynamic> res = json.decode(response.body) as List<dynamic>;
        List<ChatMessage> messages = res
            .map((json) => ChatMessage.fromMap(json as Map<String, dynamic>))
            .toList();
        return messages;
      } else {
        throw Exception('Failed to load public messages');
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

  Future<Map<String, dynamic>> updateReadReciept(
      String authToken, int messageId) async {
    final url = Uri.parse('$baseUrl/chat/read-reciept/');
    final headers = {
      'Authorization': 'Bearer $authToken',
      'Content-Type': 'application/json',
    };
    final bodyData = {"message_id": messageId};

    if (kDebugMode) {
      print('[API Request] POST: $url');
      print('[API Request] Headers: $headers');
      print('[API Request] Body: $bodyData');
    }

    try {
      final response = await http.post(
        url,
        headers: headers,
        body: jsonEncode(bodyData),
      );

      if (kDebugMode) {
        print('[API Response] Status: ${response.statusCode}');
        print('[API Response] Body: ${response.body}');
      }

      if (response.statusCode == 200) {
        final Map<String, dynamic> res =
            json.decode(response.body) as Map<String, dynamic>;
        return res;
      } else {
        throw Exception('Failed to update read reciept');
      }
    } catch (error, stacktrace) {
      if (kDebugMode) {
        print('[API Error] POST: $url');
        print('Error: $error');
        print('Stacktrace: $stacktrace');
      }
      rethrow;
    }
  }

  Future<Map<String, dynamic>> sendMessage(
    String authToken,
    String text,
    String messageType,
    int? reciepientId,
  ) async {
    final url = Uri.parse('$baseUrl/chat/send-message/');
    final headers = {
      'Authorization': 'Bearer $authToken',
      'Content-Type': 'application/json',
    };
    final bodyData = {
      "recipient_id": reciepientId,
      "text": text,
      "message_type": messageType,
    };

    if (kDebugMode) {
      print('[API Request] POST: $url');
      print('[API Request] Headers: $headers');
      print('[API Request] Body: $bodyData');
    }

    try {
      final response = await http.post(
        url,
        headers: headers,
        body: jsonEncode(bodyData),
      );

      if (kDebugMode) {
        print('[API Response] Status: ${response.statusCode}');
        print('[API Response] Body: ${response.body}');
      }

      if (response.statusCode == 201) {
        final Map<String, dynamic> res =
            json.decode(response.body) as Map<String, dynamic>;
        return res;
      } else {
        throw Exception('Failed to send message');
      }
    } catch (error, stacktrace) {
      if (kDebugMode) {
        print('[API Error] POST: $url');
        print('Error: $error');
        print('Stacktrace: $stacktrace');
      }
      rethrow;
    }
  }
}
