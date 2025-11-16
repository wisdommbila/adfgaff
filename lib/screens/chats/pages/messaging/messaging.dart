import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'package:twogeda/core/providers/user_profile_provider.dart';
import 'package:twogeda/screens/auth/token_manager.dart';
import 'package:twogeda/screens/chats/api_services/conversations_api_services.dart';
import 'package:twogeda/screens/chats/cubit/conversations/conversation_cubit.dart';
import 'package:twogeda/screens/chats/models/conversation.dart';
import 'package:twogeda/screens/chats/models/contact.dart';
import 'package:twogeda/screens/chats/pages/video_call/video_call.dart';
import 'package:twogeda/screens/chats/pages/voice_calls/voice_call.dart';
import '../../widgets/message_body/text_message_body.dart';

class MessagingPage extends StatefulWidget {
  final Contact contact;
  final Conversation? conversation;

  const MessagingPage({
    super.key,
    required this.contact,
    this.conversation,
  });

  @override
  State<MessagingPage> createState() => _MessagingPageState();
}

class _MessagingPageState extends State<MessagingPage> {
  String initialText = "";
  late Timer timer;

  @override
  void initState() {
    super.initState();
    // Optionally poll
    timer = Timer.periodic(const Duration(seconds: 20), (_) {
      _refreshAllMessages();
    });
  }

  _refreshAllMessages() async {
    final authToken = await TokenManager().getToken();
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    final mainUserEmail = userProvider.user?.user.email ?? "";
    if (authToken != null && mainUserEmail.isNotEmpty) {
      context
          .read<ConversationCubit>()
          .fetchConversations(authToken, mainUserEmail);
    }
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final partnerName = widget.contact.username.isNotEmpty
        ? widget.contact.username
        : "${widget.contact.firstName} ${widget.contact.lastName}";

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        surfaceTintColor: Colors.deepPurple,
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.white,
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              partnerName,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Row(
              children: [
                Container(
                  height: 8,
                  width: 8,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    color: Colors.green,
                  ),
                ),
                const SizedBox(width: 5),
                const Text(
                  "active now",
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const VoiceCallPage()),
            ),
            icon: const Icon(Icons.call, color: Colors.white),
          ),
          IconButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const VideoCallPage()),
            ),
            icon: const Icon(Icons.video_call, color: Colors.white),
          ),
          PopupMenuButton(
            iconColor: Colors.white,
            itemBuilder: (context) => [],
          ),
        ],
      ),
      body: Column(
        children: [
          // Build message list from the up-to-date cubit state,
          // but filter to the conversation that has this partner's email.
          Expanded(
            child: BlocBuilder<ConversationCubit, ConversationState>(
              builder: (context, state) {
                if (state is ConversationStateLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is ConversationStateLoadingFailed) {
                  return const Center(child: Text("Failed to load messages"));
                } else if (state is ConversationStateSuccess) {
                  // Attempt to find the conversation for this partner
                  final partnerEmail = widget.contact.email;
                  final conversation = state.conversations.firstWhere(
                    (c) => c.participants.first.email == partnerEmail,
                    orElse: () => widget.conversation!,
                  );
                  if (conversation.messages.isEmpty) {
                    return EmptyMessageScreen(
                      onIceBreakerClicked: (txt) =>
                          setState(() => initialText = txt),
                    );
                  }
                  final messages = conversation.messages;
                  // sort so oldest is at top, or reversed in UI
                  messages.sort((a, b) => a.createdAt.compareTo(b.createdAt));
                  return SingleChildScrollView(
                    reverse: true, // so we see the latest at bottom
                    child: Column(
                      children: messages
                          .map((message) => TextMessageBody(message: message))
                          .toList(),
                    ),
                  );
                }
                // If for some reason "initial"
                return const Center(child: CircularProgressIndicator());
              },
            ),
          ),

          ChatMessageForm(
            initialText: initialText,
            recipientId: widget.contact.id,
          ),
        ],
      ),
    );
  }
}

class EmptyMessageScreen extends StatelessWidget {
  final Function(String) onIceBreakerClicked;
  const EmptyMessageScreen({
    super.key,
    required this.onIceBreakerClicked,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(14.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Spacer(),
          const Text(
            "Ice breaker? We got you!",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          Wrap(
            children: [
              'Hi, how are you?',
              'Do you like football?',
              'Do you have an office?',
              'I like your posts.',
            ].map((txt) {
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: GestureDetector(
                  onTap: () => onIceBreakerClicked(txt),
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: Colors.grey.withOpacity(0.1),
                      border: Border.all(
                        color: Colors.grey.withOpacity(0.2),
                      ),
                    ),
                    child: Text(txt),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 100),
        ],
      ),
    );
  }
}

class ChatMessageForm extends StatefulWidget {
  final int recipientId;
  final String? initialText;

  const ChatMessageForm({
    super.key,
    this.initialText,
    required this.recipientId,
  });

  @override
  State<ChatMessageForm> createState() => _ChatMessageFormState();
}

class _ChatMessageFormState extends State<ChatMessageForm> {
  final TextEditingController textMessageController = TextEditingController();
  bool recordingAudio = false;

  _refreshAllMessages() async {
    final authToken = await TokenManager().getToken();
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    final mainUserEmail = userProvider.user?.user.email ?? "";
    if (authToken != null && mainUserEmail.isNotEmpty) {
      context
          .read<ConversationCubit>()
          .fetchConversations(authToken, mainUserEmail);
    }
  }

  _sendMessage() async {
    final authToken = await TokenManager().getToken();
    if (authToken != null) {
      // Send the message.  If your server or your local logic
      // merges it automatically, you can re-fetch all messages.
      final conversationApiService = ConversationsApiServices();
      await conversationApiService.sendPrivateMessage(
          authToken, textMessageController.text, widget.recipientId);
      textMessageController.clear();
      await _refreshAllMessages();
    }
  }

  @override
  void initState() {
    super.initState();
    if (widget.initialText != null) {
      textMessageController.text = widget.initialText!;
    }
  }

  @override
  void didUpdateWidget(covariant ChatMessageForm oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialText != widget.initialText &&
        widget.initialText != null) {
      textMessageController.text = widget.initialText!;
    }
  }

  @override
  void dispose() {
    textMessageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (recordingAudio) {
      // ... handle audio
      return Container(
        color: Colors.grey[100],
        height: 90,
        child: const Center(child: Text("Audio recording placeholder")),
      );
    }
    // Normal text input
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          Expanded(
            child: TextFormField(
              controller: textMessageController,
              style: const TextStyle(fontSize: 12),
              decoration: InputDecoration(
                suffixIcon: const Icon(Icons.attach_file),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                hintText: "Type your message",
              ),
            ),
          ),
          const SizedBox(width: 5),
          GestureDetector(
            onTap: _sendMessage,
            child: Container(
              height: 45,
              width: 45,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22.5),
                color: Colors.pink,
              ),
              child: const Icon(
                Icons.send,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
