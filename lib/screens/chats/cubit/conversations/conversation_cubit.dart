import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:twogeda/screens/chats/api_services/conversations_api_services.dart';
import 'package:twogeda/screens/chats/models/conversation.dart';
import 'package:twogeda/screens/chats/models/message.dart';

part 'conversation_state.dart';

class ConversationCubit extends Cubit<ConversationState> {
  ConversationCubit() : super(ConversationStateInitial());

  final ConversationsApiServices conversationApiService =
      ConversationsApiServices();

  /// Loads *all* direct messages from your server, groups them by “other user,”
  /// and emits them as distinct conversations.
  void fetchConversations(String authToken, String mainUserEmail) async {
    try {
      emit(ConversationStateLoading());
      // 1) load all messages from the server
      final allMessages =
          await conversationApiService.loadAllMessages(authToken);
      // 2) group them by the “other user”
      final grouped =
          Conversation.groupFromMessages(allMessages, mainUserEmail);
      // 3) done
      emit(ConversationStateSuccess(conversations: grouped));
    } catch (err) {
      emit(ConversationStateLoadingFailed());
    }
  }

  /// Example method to delete a conversation (by a pseudo ID).
  void deleteConversationById(String authToken, int conversationId) async {
    // You might or might not need this, depending on your backend.
    emit(ConversationStateLoading());
    try {
      await conversationApiService.deleteConversationById(
          authToken, conversationId);
      emit(ConversationStateInitial());
    } catch (_) {
      emit(ConversationStateLoadingFailed());
    }
  }
}
