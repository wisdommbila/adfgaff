part of 'direct_messages_cubit.dart';

enum MessagesStatus {
  loading,
  loaded,
  error,
}

class MessageState {
  final List<ChatMessage> messages;
  final MessagesStatus status;

  MessageState({
    required this.messages,
    required this.status,
  });

  factory MessageState.initial() =>
      MessageState(messages: [], status: MessagesStatus.loaded);
}
