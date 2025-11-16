import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'package:twogeda/core/providers/user_profile_provider.dart';
import 'package:twogeda/screens/auth/token_manager.dart';
// Import your ChatBloc instead of ConversationCubit
import '../../../../widgets/SideBar/bloc_navigation/navigation_bloc.dart';
import '../../bloc/chat_bloc.dart';
import '../../bloc/chat_event.dart';
import '../../bloc/chat_states.dart';
import '../../models/conversation_model.dart';

import '../../widgets/private_messages/private_messages_list_tile.dart';
import 'messaging_page.dart';


class PrivateMessagesList extends StatefulWidget {
  const PrivateMessagesList({Key? key}) : super(key: key);

  @override
  State<PrivateMessagesList> createState() => _PrivateMessagesListState();
}

class _PrivateMessagesListState extends State<PrivateMessagesList> {
  List<int> selectedMessages = [];

  @override
  void initState() {
    super.initState();
    _loadConversations();
  }

  _loadConversations() async {
    try {
      // Load conversations from chat service
      final chatBloc = BlocProvider.of<ChatBloc>(context, listen: false);
      chatBloc.add(LoadConversationsEvent());
    } catch (e) {
      // Handle error if ChatBloc is not available
      print("Error loading conversations: $e");
    }
  }

  void _navigateToMessaging(Conversation conversation) {
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    final currentUserId = userProvider.user?.user.id ?? 0;

    // Get the other participant (not the current user)
    final otherParticipant = conversation.participants.firstWhere(
          (p) => p.id != currentUserId,
      orElse: () => conversation.participants.first,
    );

    // Navigate to MessagingPage
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MessagingPage(
          conversationId: conversation.id,
          otherUser: otherParticipant,
          currentUserId: currentUserId,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color.fromARGB(255, 219, 219, 219)),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Column(
        children: [
          // Header row with unread count
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                BlocBuilder<ChatBloc, ChatState>(
                  builder: (context, state) {
                    int unreadCount = 0;
                    if (state is ChatConnectedState && state.conversations.isNotEmpty) {
                      // Calculate total unread messages from all conversations
                      for (final conversation in state.conversations) {
                        unreadCount += conversation.unreadCount;
                      }
                    }
                    return Container(
                      height: 30,
                      width: 30,
                      decoration: BoxDecoration(
                        border: Border.all(),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Center(
                        child: Text(
                          unreadCount.toString(),
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(width: 6),
                const Text(
                  "Unread Messages",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const Spacer(),
                selectedMessages.isNotEmpty
                    ? PopupMenuButton(
                  color: Colors.white,
                  itemBuilder: (context) => const [
                    PopupMenuItem(child: Text("Archive chat")),
                    PopupMenuItem(child: Text("Delete chat")),
                    PopupMenuItem(child: Text("Block user")),
                  ],
                )
                    : const SizedBox(),
              ],
            ),
          ),
          // List of conversations
          Expanded(
            child: BlocBuilder<ChatBloc, ChatState>(
              builder: (context, state) {
                // Show loading while connecting or loading conversations
                if (state is ChatConnectingState || state is ChatInitialState) {
                  return const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircularProgressIndicator(),
                        SizedBox(height: 16),
                        Text("Loading conversations..."),
                      ],
                    ),
                  );
                }

                // Show error if connection failed
                if (state is ChatDisconnectedState && state.error != null) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.error_outline, size: 48, color: Colors.red),
                        const SizedBox(height: 16),
                        Text("Failed to load conversations\n${state.error}"),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: _loadConversations,
                          child: const Text("Retry"),
                        ),
                      ],
                    ),
                  );
                }

                // Show conversations if connected and has data
                if (state is ChatConnectedState) {
                  final conversations = state.conversations;

                  print("${state.isConnected} TESTING NOWWW");

                  if (conversations.isEmpty) {
                    return const Center(child: EmptyMessages());
                  }

                  return RefreshIndicator(
                    onRefresh: () async {
                      _loadConversations();
                    },
                    child: ListView.builder(
                      itemCount: conversations.length,
                      itemBuilder: (context, index) {
                        final conversation = conversations[index];
                        return ConversationListTile(
                          conversation: conversation,
                          onSelectChange: (val) {
                            setState(() {
                              if (val) {
                                selectedMessages.add(index);
                              } else {
                                selectedMessages.remove(index);
                              }
                            });
                          },
                          onTap: () {
                            // Navigate to messaging page with conversation
                            _navigateToMessaging(conversation);
                          },
                        );
                      },
                    ),
                  );
                }

                // Default empty state
                return const Center(child: EmptyMessages());
              },
            ),
          ),
        ],
      ),
    );
  }
}

// Updated conversation list tile to work with new data structure
class ConversationListTile extends StatelessWidget {
  final Conversation conversation;
  final Function(bool) onSelectChange;
  final VoidCallback? onTap;

  const ConversationListTile({
    Key? key,
    required this.conversation,
    required this.onSelectChange,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Get the other participant (not the current user)
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    final currentUserId = userProvider.user?.user.id ?? 0;

    final otherParticipant = conversation.participants.firstWhere(
          (p) => p.id != currentUserId,
      orElse: () => conversation.participants.first,
    );

    final lastMessage = conversation.lastMessage;
    final hasUnreadMessages = conversation.unreadCount > 0;

    return ListTile(
      onTap: onTap,
      leading: CircleAvatar(
        radius: 25,
        backgroundImage: otherParticipant.profile?.profilePicture != null &&
            otherParticipant.profile!.profilePicture!.isNotEmpty
            ? NetworkImage(otherParticipant.profile!.profilePicture!)
            : null,
        child: otherParticipant.profile?.profilePicture == null ||
            otherParticipant.profile!.profilePicture!.isEmpty
            ? Text(
          otherParticipant.initials, // Use the helper method from User model
          style: const TextStyle(fontWeight: FontWeight.bold),
        )
            : null,
      ),
      title: Row(
        children: [
          Expanded(
            child: Text(
              otherParticipant.displayName, // Use the helper method from User model
              style: TextStyle(
                fontWeight: hasUnreadMessages ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
          if (hasUnreadMessages)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                conversation.unreadCount.toString(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                ),
              ),
            ),
        ],
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (lastMessage != null) ...[
            Text(
              lastMessage.text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: hasUnreadMessages ? Colors.black87 : Colors.grey,
                fontWeight: hasUnreadMessages ? FontWeight.w500 : FontWeight.normal,
              ),
            ),
            Text(
              _formatTime(lastMessage.createdAt),
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 12,
              ),
            ),
          ] else
            const Text(
              "No messages yet",
              style: TextStyle(color: Colors.grey),
            ),
        ],
      ),
      trailing: conversation.typingUsers.isNotEmpty
          ? const SizedBox(
        width: 20,
        height: 20,
        child: CircularProgressIndicator(strokeWidth: 2),
      )
          : null,
    );
  }

  String _formatTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays > 0) {
      return "${difference.inDays}d ago";
    } else if (difference.inHours > 0) {
      return "${difference.inHours}h ago";
    } else if (difference.inMinutes > 0) {
      return "${difference.inMinutes}m ago";
    } else {
      return "Just now";
    }
  }
}

/// A widget to display when there are no messages
class EmptyMessages extends StatelessWidget {
  const EmptyMessages({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset("assets/images/banner4.png"),
        Flexible(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Container(
                height: 170,
                width: 300,
                decoration: BoxDecoration(
                  color: Colors.grey.withOpacity(0.05),
                  border: Border.all(color: Colors.grey.withOpacity(0.5)),
                  borderRadius: BorderRadius.circular(10),
                ),
                alignment: Alignment.center,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Image.asset("assets/images/baloons.png"),
                    const Text(
                      "Start a conversation,\nyour messages will appear here.",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey),
                    )
                  ],
                ),
              ),
              GestureDetector(
                onTap: () {
                  final navigationBloc = BlocProvider.of<NavigationBloc>(context);
                  navigationBloc
                      .add(NavigationEvents.ConnectPageClickedEvent);
                },
                child: const Text(
                  "Connect with people now",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                    decoration: TextDecoration.underline,
                    decorationColor: Colors.blue,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// The friend selector bottom sheet
class NewChatFriendsSelector extends StatefulWidget {
  const NewChatFriendsSelector({Key? key}) : super(key: key);

  @override
  State<NewChatFriendsSelector> createState() => _NewChatFriendsSelectorState();
}

class _NewChatFriendsSelectorState extends State<NewChatFriendsSelector> {
  @override
  Widget build(BuildContext context) {
    // Implementation omitted
    return const SizedBox.shrink();
  }
}
