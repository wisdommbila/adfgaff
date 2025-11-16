// chat_state.dart
import 'package:equatable/equatable.dart';
import '../models/conversation_model.dart';

abstract class ChatState extends Equatable {
  const ChatState();

  @override
  List<Object?> get props => [];
}

// Initial state when chat is not initialized
class ChatInitialState extends ChatState {
  const ChatInitialState();
}

// State when chat is attempting to connect
class ChatConnectingState extends ChatState {
  const ChatConnectingState();
}

// State when chat is connected and operational
class ChatConnectedState extends ChatState {
  final bool isConnected;
  final List<Conversation> conversations;
  final Map<int, List<ChatMessage>> conversationMessages;
  final Map<int, TypingIndicator> typingIndicators;
  final Map<int, UserStatus> userStatuses;

  const ChatConnectedState({
    required this.isConnected,
    required this.conversations,
    required this.conversationMessages,
    required this.typingIndicators,
    required this.userStatuses,
  });

  @override
  List<Object?> get props => [
    isConnected,
    conversations,
    conversationMessages,
    typingIndicators,
    userStatuses,
  ];

  // Helper method to create a copy with updated values
  ChatConnectedState copyWith({
    bool? isConnected,
    List<Conversation>? conversations,
    Map<int, List<ChatMessage>>? conversationMessages,
    Map<int, TypingIndicator>? typingIndicators,
    Map<int, UserStatus>? userStatuses,
  }) {
    return ChatConnectedState(
      isConnected: isConnected ?? this.isConnected,
      conversations: conversations ?? this.conversations,
      conversationMessages: conversationMessages ?? this.conversationMessages,
      typingIndicators: typingIndicators ?? this.typingIndicators,
      userStatuses: userStatuses ?? this.userStatuses,
    );
  }

  // Helper methods for easier access to data
  List<ChatMessage> getMessagesForConversation(int conversationId) {
    return conversationMessages[conversationId] ?? [];
  }

  List<User> getTypingUsersForConversation(int conversationId) {
    return conversations
        .firstWhere(
          (conv) => conv.id == conversationId,
      orElse: () =>  Conversation(
        id: 0,
        participants: [],
        messageType: '',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        lastMessageAt: DateTime.now(),
        unreadCount: 0,
        typingUsers: [],
      ),
    )
        .typingUsers;
  }

  int getTotalUnreadCount() {
    return conversations.fold<int>(
      0,
          (total, conversation) => total + conversation.unreadCount,
    );
  }

  bool isUserOnline(int userId) {
    final userStatus = userStatuses[userId];
    return userStatus?.status == 'online';
  }
}

// State when chat is disconnected
class ChatDisconnectedState extends ChatState {
  final String? error;

  const ChatDisconnectedState({this.error});

  @override
  List<Object?> get props => [error];
}

// State when loading conversations or messages
class ChatLoadingState extends ChatState {
  final String? message;

  const ChatLoadingState({this.message});

  @override
  List<Object?> get props => [message];
}

// State for specific errors that don't disconnect the chat
class ChatErrorState extends ChatState {
  final String error;
  final String? action; // What action caused the error

  const ChatErrorState(this.error, {this.action});

  @override
  List<Object?> get props => [error, action];
}
