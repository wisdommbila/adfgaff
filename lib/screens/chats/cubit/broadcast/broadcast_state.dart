part of 'broadcast_cubit.dart';

enum BroadcastMessagesStatus {
  loading,
  success,
  error,
}

class BroadcastState {
  final List<ChatMessage> messages;
  final BroadcastMessagesStatus status;

  BroadcastState({
    required this.messages,
    required this.status,
  });

  factory BroadcastState.initial() =>
      BroadcastState(messages: [], status: BroadcastMessagesStatus.success);
}
