import 'dart:async';
import 'dart:convert';
import 'package:web_socket_channel/web_socket_channel.dart';
class ChatService {
  static const String baseUrl = 'wss://api.dev.2geda.net/ws/user';

  WebSocketChannel? _channel;
  StreamController<Map<String, dynamic>>? _messageController;
  bool _isConnected = false;

  Stream<Map<String, dynamic>> get messageStream =>
      _messageController?.stream ?? const Stream.empty();

  bool get isConnected => _isConnected;

  Future<void> connect(int userId, String jwtToken) async {
    try {
      final uri = Uri.parse('$baseUrl/$userId/?token=$jwtToken');
      _channel = WebSocketChannel.connect(uri);
      _messageController = StreamController<Map<String, dynamic>>.broadcast();
            print("SOCKET TEST ===> ${userId}");
      print("SOCKET TEST ===> ${jwtToken}");
      _channel!.stream.listen(
            (data) {
          try {
            final message = json.decode(data);
            _messageController?.add(message);
          } catch (e) {
            print('Error parsing WebSocket message: $e');
          }
        },
        onError: (error) {
          print('WebSocket error: $error');
          _isConnected = false;
          _messageController?.addError(error);
        },
        onDone: () {
          print('WebSocket connection closed');
          _isConnected = false;
          _messageController?.close();
        },
      );

      _isConnected = true;
    } catch (e) {
      print('Failed to connect: $e');
      _isConnected = false;
      rethrow;
    }
  }

  void sendMessage(Map<String, dynamic> message) {
    if (_isConnected && _channel != null) {
      _channel!.sink.add(json.encode(message));
    } else {
      throw Exception('Not connected to WebSocket');
    }
  }

  void sendTextMessage({
    int? targetUserId,
    int? conversationId,
    required String text,
    String? attachment,
    String? mediaType,
    int? replyTo,
  }) {
    final message = <String, dynamic>{
      'type': 'send_message',
      'text': text,
    };

    if (targetUserId != null) {
      message['target_user_id'] = targetUserId;
    }
    if (conversationId != null) {
      message['conversation_id'] = conversationId;
    }
    if (attachment != null) {
      message['attachment'] = attachment;
    }
    if (mediaType != null) {
      message['media_type'] = mediaType;
    }
    if (replyTo != null) {
      message['reply_to'] = replyTo;
    }

    sendMessage(message);
  }

  void startConversation(int targetUserId) {
    sendMessage({
      'type': 'start_conversation',
      'target_user_id': targetUserId,
    });
  }

  void loadConversations() {
    sendMessage({'type': 'load_conversations'});
  }

  void loadConversationHistory(int conversationId, {int limit = 20, String? cursor}) {
    final message = {
      'type': 'load_conversation_history',
      'conversation_id': conversationId,
      'limit': limit,
    };

    if (cursor != null) {
      message['cursor'] = cursor;
    }

    sendMessage(message);
  }

  void startTyping(int conversationId) {
    sendMessage({
      'type': 'typing_start',
      'conversation_id': conversationId,
    });
  }

  void stopTyping(int conversationId) {
    sendMessage({
      'type': 'typing_stop',
      'conversation_id': conversationId,
    });
  }

  void markMessagesSeen(int conversationId, List<int> messageIds) {
    sendMessage({
      'type': 'mark_seen',
      'conversation_id': conversationId,
      'message_ids': messageIds,
    });
  }

  Future<void> disconnect() async {
    _isConnected = false;
    await _channel?.sink.close();
    await _messageController?.close();
    _channel = null;
    _messageController = null;
  }
}
