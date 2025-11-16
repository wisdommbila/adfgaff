import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:twogeda/APIServices/api_config.dart';
import 'package:twogeda/screens/chats/models/message.dart';

class ConversationsApiServices {
  final String baseUrl = "${ApiConfig.baseUrl}/api";

  // 1) Load ALL direct messages from your endpoint.
  Future<List<ChatMessage>> loadAllMessages(String authToken) async {
    final url = Uri.parse('$baseUrl/chat/send-message/');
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
        final Map<String, dynamic> parsed =
            json.decode(response.body) as Map<String, dynamic>;

        final List<dynamic> data = parsed['data'] ?? [];
        List<ChatMessage> messages = data
            .map((json) => ChatMessage.fromMap(json as Map<String, dynamic>))
            .toList();
        return messages;
      } else {
        throw Exception('Failed to load messages');
      }
    } catch (e, stack) {
      if (kDebugMode) {
        print('[API Error] GET: $url');
        print('Error: $e');
        print('Stacktrace: $stack');
      }
      rethrow;
    }
  }

  // 2) Start a conversation
  Future<Map<String, dynamic>> startConversation(
    String authToken,
    String messageType,
    int recipientId,
    List<int> participants,
  ) async {
    final url = Uri.parse('$baseUrl/chat/conversations/');
    final headers = {
      'Authorization': 'Bearer $authToken',
      'Content-Type': 'application/json',
    };
    final bodyData = {
      "message_type": messageType,
      "recipient_id": recipientId,
      "participants": participants,
    };

    if (kDebugMode) {
      print('[API Request] POST: $url');
      print('[API Request] Headers: $headers');
      print('[API Request] Body: ${jsonEncode(bodyData)}');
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
        return json.decode(response.body) as Map<String, dynamic>;
      } else {
        throw Exception('Failed to start conversation');
      }
    } catch (e, stack) {
      if (kDebugMode) {
        print('[API Error] POST: $url');
        print('Error: $e');
        print('Stacktrace: $stack');
      }
      rethrow;
    }
  }

  // 3) Delete conversation (if your backend supports it)
  Future<int> deleteConversationById(String authToken, int id) async {
    final url = Uri.parse('$baseUrl/chat/conversations/$id/delete');
    final headers = {
      'Authorization': 'Bearer $authToken',
      'Content-Type': 'application/json',
    };

    if (kDebugMode) {
      print('[API Request] DELETE: $url');
      print('[API Request] Headers: $headers');
    }

    try {
      final response = await http.delete(url, headers: headers);

      if (kDebugMode) {
        print('[API Response] Status: ${response.statusCode}');
        print('[API Response] Body: ${response.body}');
      }

      return response.statusCode;
    } catch (e, stack) {
      if (kDebugMode) {
        print('[API Error] DELETE: $url');
        print('Error: $e');
        print('Stacktrace: $stack');
      }
      rethrow;
    }
  }

  // 4) Send private message
  Future<int> sendPrivateMessage(
      String authToken, String messageBody, int recipientId) async {
    final url = Uri.parse('$baseUrl/chat/send-message/');
    final headers = {
      'Authorization': 'Bearer $authToken',
      'Content-Type': 'application/json',
    };
    final bodyData = {
      "recipient_id": recipientId,
      "text": messageBody,
      "message_type": "direct_message",
    };

    if (kDebugMode) {
      print('[API Request] POST: $url');
      print('[API Request] Headers: $headers');
      print('[API Request] Body: ${jsonEncode(bodyData)}');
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

      return response.statusCode;
    } catch (e, stack) {
      if (kDebugMode) {
        print('[API Error] POST: $url');
        print('Error: $e');
        print('Stacktrace: $stack');
      }
      rethrow;
    }
  }

  // 5) Send public message
  Future<int> sendPublicMessage(String authToken, String messageBody) async {
    final url = Uri.parse('$baseUrl/chat/send-message/');
    final headers = {
      'Authorization': 'Bearer $authToken',
      'Content-Type': 'application/json',
    };
    final bodyData = {
      "text": messageBody,
      "message_type": "public_messages",
    };

    if (kDebugMode) {
      print('[API Request] POST: $url');
      print('[API Request] Headers: $headers');
      print('[API Request] Body: ${jsonEncode(bodyData)}');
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

      return response.statusCode;
    } catch (e, stack) {
      if (kDebugMode) {
        print('[API Error] POST: $url');
        print('Error: $e');
        print('Stacktrace: $stack');
      }
      rethrow;
    }
  }
}
