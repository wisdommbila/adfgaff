// chat_models.dart
class ChatMessage {
  final int id;
  final int senderId;
  final int? targetUserId;
  final int? conversationId;
  final String text;
  final String? attachment;
  final String? mediaType;
  final int? replyTo;
  final DateTime timestamp;
  final bool isSeen;
  final bool isSent;

  ChatMessage({
    required this.id,
    required this.senderId,
    this.targetUserId,
    this.conversationId,
    required this.text,
    this.attachment,
    this.mediaType,
    this.replyTo,
    required this.timestamp,
    this.isSeen = false,
    this.isSent = true,
  });

  factory ChatMessage.fromJson(Map<String, dynamic> json) {
    return ChatMessage(
      id: json['id'] ?? 0,
      senderId: json['sender_id'] ?? 0,
      targetUserId: json['target_user_id'],
      conversationId: json['conversation_id'],
      text: json['text'] ?? '',
      attachment: json['attachment'],
      mediaType: json['media_type'],
      replyTo: json['reply_to'],
      timestamp: DateTime.parse(json['timestamp'] ?? DateTime.now().toIso8601String()),
      isSeen: json['is_seen'] ?? false,
      isSent: json['is_sent'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'sender_id': senderId,
      'target_user_id': targetUserId,
      'conversation_id': conversationId,
      'text': text,
      'attachment': attachment,
      'media_type': mediaType,
      'reply_to': replyTo,
      'timestamp': timestamp.toIso8601String(),
      'is_seen': isSeen,
      'is_sent': isSent,
    };
  }
}



class TypingIndicator {
  final int conversationId;
  final int userId;
  final bool isTyping;

  TypingIndicator({
    required this.conversationId,
    required this.userId,
    required this.isTyping,
  });
}

class UserStatus {
  final int userId;
  final bool isOnline;
  final DateTime? lastSeen;

  UserStatus({
    required this.userId,
    required this.isOnline,
    this.lastSeen,
  });

  factory UserStatus.fromJson(Map<String, dynamic> json) {
    return UserStatus(
      userId: json['user_id'],
      isOnline: json['is_online'] ?? false,
      lastSeen: json['last_seen'] != null
          ? DateTime.parse(json['last_seen'])
          : null,
    );
  }
}
