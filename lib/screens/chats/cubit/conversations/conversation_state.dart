part of 'conversation_cubit.dart';

@immutable
class ConversationState {}

class ConversationStateInitial extends ConversationState {}

class ConversationStateLoading extends ConversationState {}

class ConversationStateLoadingFailed extends ConversationState {}

class ConversationMessagesLoaded extends ConversationState {}

class ConversationStateSuccess extends ConversationState {
  final List<Conversation> conversations;

  ConversationStateSuccess({
    required this.conversations,
  });
}
