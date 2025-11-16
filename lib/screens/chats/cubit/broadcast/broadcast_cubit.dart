import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:twogeda/screens/chats/api_services/messages_api_services.dart';
import 'package:twogeda/screens/chats/models/message.dart';

part 'broadcast_state.dart';

class BroadcastCubit extends Cubit<BroadcastState> {
  BroadcastCubit() : super(BroadcastState.initial());

  final ChatMessagesApiServices chatMessagesApiServices =
      ChatMessagesApiServices();

  void loadPublicMessages(String authToken) {
    emit(BroadcastState(
        messages: state.messages, status: BroadcastMessagesStatus.loading));
    chatMessagesApiServices.getPublicMessages(authToken).then((res) {
      emit(BroadcastState(
          messages: res, status: BroadcastMessagesStatus.success));
    }).catchError((err) {
      print(err);
      emit(BroadcastState(
          messages: state.messages, status: BroadcastMessagesStatus.error));
    });
  }

  void sendPrivateMessage(String authToken, String messageBody,
      int reciepientId, int? conversationId) {
    chatMessagesApiServices
        .sendMessage(authToken, messageBody, "public_messages", null)
        .then(
      (r) {
        loadPublicMessages(authToken);
      },
    ).catchError((err) {
      if (kDebugMode) print(err);
    });
  }
}
