// chat_event.dart
import 'package:equatable/equatable.dart';
import '../models/conversation_model.dart';


abstract class ChatEvent extends Equatable {
  const ChatEvent();

  @override
  List<Object?> get props => [];
}

// Connection Events
class ChatInitializeEvent extends ChatEvent {
  final int userId;
  final String jwtToken;

  const ChatInitializeEvent({
    required this.userId,
    required this.jwtToken,
  });

  @override
  List<Object?> get props => [userId, jwtToken];
}

class ChatDisconnectEvent extends ChatEvent {
  const ChatDisconnectEvent();
}

class ConnectionStatusEvent extends ChatEvent {
  final bool isConnected;
  final String? error;

  const ConnectionStatusEvent(this.isConnected, [this.error]);

  @override
  List<Object?> get props => [isConnected, error];
}

// Message Events
class SendMessageEvent extends ChatEvent {
  final int? targetUserId;
  final int? conversationId;
  final String text;
  final String? attachment;
  final String? mediaType;
  final int? replyTo;

  const SendMessageEvent({
    this.targetUserId,
    this.conversationId,
    required this.text,
    this.attachment,
    this.mediaType,
    this.replyTo,
  });

  @override
  List<Object?> get props => [
    targetUserId,
    conversationId,
    text,
    attachment,
    mediaType,
    replyTo,
  ];
}

class MessageReceivedEvent extends ChatEvent {
  final ChatMessage message;

  const MessageReceivedEvent(this.message);

  @override
  List<Object?> get props => [message];
}

class MessageSentConfirmationEvent extends ChatEvent {
  final int messageId;
  final int conversationId;
  final DateTime timestamp;

  const MessageSentConfirmationEvent(this.messageId, this.conversationId, this.timestamp);

  @override
  List<Object?> get props => [messageId, conversationId, timestamp];
}

// Conversation Events
class StartConversationEvent extends ChatEvent {
  final int targetUserId;

  const StartConversationEvent(this.targetUserId);

  @override
  List<Object?> get props => [targetUserId];
}

class LoadConversationsEvent extends ChatEvent {
  const LoadConversationsEvent();
}

class ConversationsLoadedEvent extends ChatEvent {
  final List<Conversation> conversations;

  const ConversationsLoadedEvent(this.conversations);

  @override
  List<Object?> get props => [conversations];
}

class ConversationCreatedEvent extends ChatEvent {
  final Conversation conversation;

  const ConversationCreatedEvent(this.conversation);

  @override
  List<Object?> get props => [conversation];
}

class LoadConversationHistoryEvent extends ChatEvent {
  final int conversationId;
  final int limit;
  final String? cursor;

  const LoadConversationHistoryEvent({
    required this.conversationId,
    this.limit = 20,
    this.cursor,
  });

  @override
  List<Object?> get props => [conversationId, limit, cursor];
}

class ConversationHistoryLoadedEvent extends ChatEvent {
  final int conversationId;
  final List<ChatMessage> messages;

  const ConversationHistoryLoadedEvent(this.conversationId, this.messages);

  @override
  List<Object?> get props => [conversationId, messages];
}

// Typing Events
class StartTypingEvent extends ChatEvent {
  final int conversationId;

  const StartTypingEvent(this.conversationId);

  @override
  List<Object?> get props => [conversationId];
}

class StopTypingEvent extends ChatEvent {
  final int conversationId;

  const StopTypingEvent(this.conversationId);

  @override
  List<Object?> get props => [conversationId];
}

class TypingIndicatorEvent extends ChatEvent {
  final TypingIndicator indicator;

  const TypingIndicatorEvent(this.indicator);

  @override
  List<Object?> get props => [indicator];
}

// Message Status Events
class MarkMessagesSeenEvent extends ChatEvent {
  final int conversationId;
  final List<int> messageIds;

  const MarkMessagesSeenEvent({
    required this.conversationId,
    required this.messageIds,
  });

  @override
  List<Object?> get props => [conversationId, messageIds];
}

class MessagesSeenEvent extends ChatEvent {
  final int conversationId;
  final List<int> messageIds;

  const MessagesSeenEvent(this.conversationId, this.messageIds);

  @override
  List<Object?> get props => [conversationId, messageIds];
}

// User Status Events
class UserStatusEvent extends ChatEvent {
  final UserStatus status;

  const UserStatusEvent(this.status);

  @override
  List<Object?> get props => [status];
}
