import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:twogeda/screens/chats/api_services/conversations_api_services.dart';
import 'package:twogeda/screens/chats/api_services/messages_api_services.dart';
import 'package:twogeda/screens/chats/models/message.dart';

part 'direct_messages_state.dart';

class MessagesCubit extends Cubit<MessageState> {
  MessagesCubit() : super(MessageState.initial());

  final ChatMessagesApiServices chatMessagesApiServices =
      ChatMessagesApiServices();
  final ConversationsApiServices conversationsApiServices =
      ConversationsApiServices();

  /// Optionally load *all* direct messages (like the ConversationCubit),
  /// storing them in this cubit's state.
  Future<void> loadAllMessages(String authToken) async {
    emit(
        MessageState(messages: state.messages, status: MessagesStatus.loading));
    try {
      // This hits the endpoint that returns all direct messages in [data]
      final allMessages =
          await conversationsApiServices.loadAllMessages(authToken);
      emit(MessageState(messages: allMessages, status: MessagesStatus.loaded));
    } catch (err) {
      if (kDebugMode) print(err);
      emit(
          MessageState(messages: state.messages, status: MessagesStatus.error));
    }
  }

  /// Sends a private message to [recipientId].
  /// We do NOT store a single conversation ID, because the server
  /// doesn't return a conversation-level ID in your JSON schema.
  /// Instead, after sending, re-fetch all messages or do local insertion.
  Future<void> sendPrivateMessage(
      String authToken, String messageBody, int recipientId) async {
    try {
      // 1) Actually send to server
      await chatMessagesApiServices.sendMessage(
        authToken,
        messageBody,
        "direct_message",
        recipientId,
      );

      // 2) Optionally do a local insertion
      final newMessage = ChatMessage(
        id: null,
        sender: null,
        participants: null, // You could fill this if you wish
        text: messageBody,
        read: false,
        createdAt: DateTime.now(),
      );
      final updated = [...state.messages, newMessage];
      emit(MessageState(messages: updated, status: MessagesStatus.loaded));

      // 3) Optionally re-fetch from server to stay in sync
      // await loadAllMessages(authToken);
    } catch (err) {
      if (kDebugMode) print(err);
      // handle error as needed
    }
  }

  /// Delete a specific message by ID, then re-fetch or update local state.
  Future<void> deleteMessageById(String authToken, int id) async {
    try {
      await chatMessagesApiServices.deleteMessageById(authToken, id);
      final newList =
          state.messages.where((message) => message.id != id).toList();
      emit(MessageState(messages: newList, status: MessagesStatus.loaded));
      // If you prefer to re-fetch after deletion:
      // await loadAllMessages(authToken);
    } catch (err) {
      if (kDebugMode) print(err);
    }
  }
}
