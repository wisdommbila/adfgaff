// chat_bloc.dart
import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../api_services/chat_service.dart';
import '../models/conversation_model.dart';
import 'chat_event.dart';
import 'chat_states.dart';


class ChatBloc extends Bloc<ChatEvent, ChatState> {
  final ChatService _chatService = ChatService();
  StreamSubscription? _messageSubscription;

  ChatBloc() : super(const ChatInitialState()) {
    // Connection events
    on<ChatInitializeEvent>(_onInitialize);
    on<ChatDisconnectEvent>(_onDisconnect);
    on<ConnectionStatusEvent>(_onConnectionStatus);

    // Message events
    on<SendMessageEvent>(_onSendMessage);
    on<MessageReceivedEvent>(_onMessageReceived);
    on<MessageSentConfirmationEvent>(_onMessageSentConfirmation);

    // Conversation events
    on<StartConversationEvent>(_onStartConversation);
    on<LoadConversationsEvent>(_onLoadConversations);
    on<ConversationsLoadedEvent>(_onConversationsLoaded);
    on<ConversationCreatedEvent>(_onConversationCreated);
    on<LoadConversationHistoryEvent>(_onLoadConversationHistory);
    on<ConversationHistoryLoadedEvent>(_onConversationHistoryLoaded);

    // Typing events
    on<StartTypingEvent>(_onStartTyping);
    on<StopTypingEvent>(_onStopTyping);
    on<TypingIndicatorEvent>(_onTypingIndicator);

    // Message status events
    on<MarkMessagesSeenEvent>(_onMarkMessagesSeen);
    on<MessagesSeenEvent>(_onMessagesSeen);

    // User status events
    on<UserStatusEvent>(_onUserStatus);
  }

  // Connection event handlers
  Future<void> _onInitialize(ChatInitializeEvent event, Emitter<ChatState> emit) async {
    try {
      emit(const ChatConnectingState());

      await _chatService.connect(event.userId, event.jwtToken);

      // Listen to WebSocket messages
      _messageSubscription = _chatService.messageStream.listen(
            (data) {
          _handleWebSocketMessage(data);
        },
        onError: (error) {
          add(ConnectionStatusEvent(false, error.toString()));
        },
      );

      emit(const ChatConnectedState(
        isConnected: true,
        conversations: [],
        conversationMessages: {},
        typingIndicators: {},
        userStatuses: {},
      ));

      // Load initial conversations after successful connection
      add(const LoadConversationsEvent());

    } catch (e) {
      emit(ChatDisconnectedState(error: 'Failed to initialize chat: $e'));
    }
  }

  Future<void> _onDisconnect(ChatDisconnectEvent event, Emitter<ChatState> emit) async {
    await _messageSubscription?.cancel();
    await _chatService.disconnect();
    emit(const ChatDisconnectedState());
  }

  void _onConnectionStatus(ConnectionStatusEvent event, Emitter<ChatState> emit) {
    if (event.isConnected) {
      if (state is! ChatConnectedState) {
        emit(const ChatConnectedState(
          isConnected: true,
          conversations: [],
          conversationMessages: {},
          typingIndicators: {},
          userStatuses: {},
        ));
      }
    } else {
      emit(ChatDisconnectedState(error: event.error));
    }
  }

  // Message event handlers
  void _onSendMessage(SendMessageEvent event, Emitter<ChatState> emit) {
    try {
      _chatService.sendTextMessage(
        targetUserId: event.targetUserId,
        conversationId: event.conversationId,
        text: event.text,
        attachment: event.attachment,
        mediaType: event.mediaType,
        replyTo: event.replyTo,
      );
    } catch (e) {
      emit(ChatErrorState('Failed to send message: $e', action: 'send_message'));
    }
  }

  void _onMessageReceived(MessageReceivedEvent event, Emitter<ChatState> emit) {
    if (state is ChatConnectedState) {
      final currentState = state as ChatConnectedState;
      final conversationId = event.message.conversation;

      // Update conversation messages
      final updatedMessages = Map<int, List<ChatMessage>>.from(currentState.conversationMessages);
      final messages = List<ChatMessage>.from(updatedMessages[conversationId] ?? []);
      messages.add(event.message);
      updatedMessages[conversationId] = messages;

      // Update conversation list with new last message
      final updatedConversations = currentState.conversations.map((conv) {
        if (conv.id == conversationId) {
          return Conversation(
            id: conv.id,
            participants: conv.participants,
            messageType: conv.messageType,
            createdAt: conv.createdAt,
            updatedAt: DateTime.now(),
            lastMessageAt: event.message.createdAt,
            lastMessage: event.message,
            unreadCount: conv.unreadCount + 1, // Increment unread count
            typingUsers: conv.typingUsers,
            membershipInfo: conv.membershipInfo,
          );
        }
        return conv;
      }).toList();

      emit(currentState.copyWith(
        conversations: updatedConversations,
        conversationMessages: updatedMessages,
      ));
    }
  }

  void _onMessageSentConfirmation(MessageSentConfirmationEvent event, Emitter<ChatState> emit) {
    if (state is ChatConnectedState) {
      final currentState = state as ChatConnectedState;
      final conversationMessages = Map<int, List<ChatMessage>>.from(currentState.conversationMessages);

      // Find and update the message delivery status
      final messages = conversationMessages[event.conversationId];
      if (messages != null) {
        final updatedMessages = messages.map((message) {
          if (message.id == event.messageId) {
            // Update message to mark as sent/delivered
            return ChatMessage(
              id: message.id,
              conversation: message.conversation,
              sender: message.sender,
              receiver: message.receiver,
              text: message.text,
              messageType: message.messageType,
              attachment: message.attachment,
              attachmentName: message.attachmentName,
              attachmentSize: message.attachmentSize,
              attachmentUrl: message.attachmentUrl,
              replyTo: message.replyTo,
              replyToMessage: message.replyToMessage,
              createdAt: message.createdAt,
              updatedAt: event.timestamp,
              deliveryStatus: 'sent', // Update delivery status
              messageStatus: message.messageStatus,
              isSeenByUser: message.isSeenByUser,
              deliveryInfo: message.deliveryInfo,
              isDeleted: message.isDeleted,
            );
          }
          return message;
        }).toList();

        conversationMessages[event.conversationId] = updatedMessages;
        emit(currentState.copyWith(conversationMessages: conversationMessages));
      }
    }
  }

  // Conversation event handlers
  void _onStartConversation(StartConversationEvent event, Emitter<ChatState> emit) {
    try {
      _chatService.startConversation(event.targetUserId);
    } catch (e) {
      emit(ChatErrorState('Failed to start conversation: $e', action: 'start_conversation'));
    }
  }

  void _onLoadConversations(LoadConversationsEvent event, Emitter<ChatState> emit) {
    try {
      _chatService.loadConversations();
    } catch (e) {
      emit(ChatErrorState('Failed to load conversations: $e', action: 'load_conversations'));
    }
  }

  void _onConversationsLoaded(ConversationsLoadedEvent event, Emitter<ChatState> emit) {
    if (state is ChatConnectedState) {
      final currentState = state as ChatConnectedState;
      emit(currentState.copyWith(conversations: event.conversations));
    } else {
      // If not connected, emit connected state with conversations
      emit(ChatConnectedState(
        isConnected: true,
        conversations: event.conversations,
        conversationMessages: const {},
        typingIndicators: const {},
        userStatuses: const {},
      ));
    }
  }

  void _onConversationCreated(ConversationCreatedEvent event, Emitter<ChatState> emit) {
    if (state is ChatConnectedState) {
      final currentState = state as ChatConnectedState;
      final updatedConversations = List<Conversation>.from(currentState.conversations);

      // Add new conversation if it doesn't exist
      if (!updatedConversations.any((conv) => conv.id == event.conversation.id)) {
        updatedConversations.insert(0, event.conversation); // Add to beginning
        emit(currentState.copyWith(conversations: updatedConversations));
      }
    }
  }

  void _onLoadConversationHistory(LoadConversationHistoryEvent event, Emitter<ChatState> emit) {
    try {
      _chatService.loadConversationHistory(
        event.conversationId,
        limit: event.limit,
        cursor: event.cursor,
      );
    } catch (e) {
      emit(ChatErrorState('Failed to load conversation history: $e', action: 'load_history'));
    }
  }

  void _onConversationHistoryLoaded(ConversationHistoryLoadedEvent event, Emitter<ChatState> emit) {
    if (state is ChatConnectedState) {
      final currentState = state as ChatConnectedState;
      final updatedMessages = Map<int, List<ChatMessage>>.from(currentState.conversationMessages);
      updatedMessages[event.conversationId] = event.messages;

      emit(currentState.copyWith(conversationMessages: updatedMessages));
    }
  }

  // Typing event handlers
  void _onStartTyping(StartTypingEvent event, Emitter<ChatState> emit) {
    try {
      _chatService.startTyping(event.conversationId);
    } catch (e) {
      emit(ChatErrorState('Failed to start typing: $e', action: 'start_typing'));
    }
  }

  void _onStopTyping(StopTypingEvent event, Emitter<ChatState> emit) {
    try {
      _chatService.stopTyping(event.conversationId);
    } catch (e) {
      emit(ChatErrorState('Failed to stop typing: $e', action: 'stop_typing'));
    }
  }

  void _onTypingIndicator(TypingIndicatorEvent event, Emitter<ChatState> emit) {
    if (state is ChatConnectedState) {
      final currentState = state as ChatConnectedState;
      final conversationId = event.indicator.conversationId;

      // Update typing users in the conversation
      final updatedConversations = currentState.conversations.map((conv) {
        if (conv.id == conversationId) {
          final updatedTypingUsers = List<User>.from(conv.typingUsers);

          if (event.indicator.isTyping) {
            // Add user to typing list if not already there
            if (!updatedTypingUsers.any((u) => u.id == event.indicator.user.id)) {
              updatedTypingUsers.add(event.indicator.user);
            }
          } else {
            // Remove user from typing list
            updatedTypingUsers.removeWhere((u) => u.id == event.indicator.user.id);
          }

          return Conversation(
            id: conv.id,
            participants: conv.participants,
            messageType: conv.messageType,
            createdAt: conv.createdAt,
            updatedAt: conv.updatedAt,
            lastMessageAt: conv.lastMessageAt,
            lastMessage: conv.lastMessage,
            unreadCount: conv.unreadCount,
            typingUsers: updatedTypingUsers,
            membershipInfo: conv.membershipInfo,
          );
        }
        return conv;
      }).toList();

      emit(currentState.copyWith(conversations: updatedConversations));
    }
  }

  // Message status event handlers
  void _onMarkMessagesSeen(MarkMessagesSeenEvent event, Emitter<ChatState> emit) {
    try {
      _chatService.markMessagesSeen(event.conversationId, event.messageIds);
    } catch (e) {
      emit(ChatErrorState('Failed to mark messages as seen: $e', action: 'mark_seen'));
    }
  }

  void _onMessagesSeen(MessagesSeenEvent event, Emitter<ChatState> emit) {
    if (state is ChatConnectedState) {
      final currentState = state as ChatConnectedState;
      final conversationMessages = Map<int, List<ChatMessage>>.from(currentState.conversationMessages);

      // Mark specified messages as seen
      final messages = conversationMessages[event.conversationId];
      if (messages != null) {
        final updatedMessages = messages.map((message) {
          if (event.messageIds.contains(message.id)) {
            // Update message to mark as seen
            return ChatMessage(
              id: message.id,
              conversation: message.conversation,
              sender: message.sender,
              receiver: message.receiver,
              text: message.text,
              messageType: message.messageType,
              attachment: message.attachment,
              attachmentName: message.attachmentName,
              attachmentSize: message.attachmentSize,
              attachmentUrl: message.attachmentUrl,
              replyTo: message.replyTo,
              replyToMessage: message.replyToMessage,
              createdAt: message.createdAt,
              updatedAt: message.updatedAt,
              deliveryStatus: message.deliveryStatus,
              messageStatus: message.messageStatus,
              isSeenByUser: true, // Mark as seen
              deliveryInfo: message.deliveryInfo,
              isDeleted: message.isDeleted,
            );
          }
          return message;
        }).toList();

        conversationMessages[event.conversationId] = updatedMessages;
        emit(currentState.copyWith(conversationMessages: conversationMessages));
      }
    }
  }

  // User status event handlers
  void _onUserStatus(UserStatusEvent event, Emitter<ChatState> emit) {
    if (state is ChatConnectedState) {
      final currentState = state as ChatConnectedState;
      final updatedStatuses = Map<int, UserStatus>.from(currentState.userStatuses);
      updatedStatuses[event.status.user.id] = event.status;

      emit(currentState.copyWith(userStatuses: updatedStatuses));
    }
  }

  // WebSocket message handling
  void _handleWebSocketMessage(Map<String, dynamic> data) {
    final type = data['type'] as String?;

    try {
      switch (type) {
        case 'chat_message':
          final message = ChatMessage.fromJson(data);
          add(MessageReceivedEvent(message));
          break;

        case 'conversations_list':
        // Handle the full conversation list response
          final conversationListResponse = ConversationListResponse.fromJson(data);
          add(ConversationsLoadedEvent(conversationListResponse.conversations));
          break;

        case 'conversation_history':
          final conversationId = data['conversation_id'] as int;
          final messagesData = data['messages'] as List<dynamic>? ?? [];
          final messages = messagesData
              .map((m) => ChatMessage.fromJson(m as Map<String, dynamic>))
              .toList();
          add(ConversationHistoryLoadedEvent(conversationId, messages));
          break;

        case 'typing_indicator':
        // Updated to use proper User model
          final conversationId = data['conversation_id'] as int;
          final userData = data['user'] as Map<String, dynamic>? ?? {};
          final user = User.fromJson(userData);
          final isTyping = data['is_typing'] ?? false;

          final indicator = TypingIndicator(
            conversationId: conversationId,
            user: user,
            isTyping: isTyping,
          );
          add(TypingIndicatorEvent(indicator));
          break;

        case 'user_status':
          final status = UserStatus.fromJson(data);
          add(UserStatusEvent(status));
          break;

        case 'message_sent':
          final messageId = data['message_id'] as int;
          final conversationId = data['conversation_id'] as int;
          final timestamp = DateTime.tryParse(data['timestamp'] ?? '') ?? DateTime.now();
          add(MessageSentConfirmationEvent(messageId, conversationId, timestamp));
          break;

        case 'conversation_started':
        // Handle new conversation created
          final conversation = Conversation.fromJson(data['conversation']);
          add(ConversationCreatedEvent(conversation));
          break;

        case 'messages_seen':
        // Handle messages seen confirmation
          final conversationId = data['conversation_id'] as int;
          final messageIds = (data['message_ids'] as List<dynamic>?)
              ?.map((id) => id as int)
              .toList() ?? [];
          add(MessagesSeenEvent(conversationId, messageIds));
          break;

        default:
          print('Unknown WebSocket message type: $type');
      }
    } catch (e) {
      print('Error parsing WebSocket message: $e');
      print('Data: $data');
    }
  }

  @override
  Future<void> close() {
    _messageSubscription?.cancel();
    _chatService.disconnect();
    return super.close();
  }
}
