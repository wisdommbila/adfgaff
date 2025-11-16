import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'package:repository/profile/profile_bloc.dart';
import 'package:repository/profile/profile_events.dart';
import 'package:repository/profile/profile_states.dart';
import '../../widgets/active_friends/active_friends_list.dart';
import '../../widgets/chat_category_card.dart';
import '../../widgets/private_messages/private_messages_list.dart';
import '../../widgets/public_messages/public_messages_list.dart';
import 'package:twogeda/screens/chats/cubit/conversations/conversation_cubit.dart';
import 'package:twogeda/screens/chats/cubit/broadcast/broadcast_cubit.dart';
import 'package:twogeda/screens/auth/token_manager.dart';
import 'package:twogeda/core/providers/user_profile_provider.dart';

class ChatHome extends StatefulWidget {
  const ChatHome({super.key});

  @override
  State<ChatHome> createState() => _ChatHomeState();
}

class _ChatHomeState extends State<ChatHome> {
  int selectedIndex = 0;
  final List<Widget> lists = const [
    PrivateMessagesList(),
    PublicMessagesList(),
    ActiveFriendsList(),
  ];

  String? _token; // Store token for later use

  @override
  void initState() {
    super.initState();
    _fetchCounts();
  }

  // Trigger API calls once to fetch necessary data.
  Future<void> _fetchCounts() async {
    _token = await TokenManager().getToken();
    final token = _token;
    if (token == null) return;

    // Fetch the user profile. We won't access the user email until after the profile is retrieved.
    final profileBloc = context.read<ProfileBloc>();
    profileBloc.add(GetUserProfile(token: token));

    // Fetch public messages (doesn't require the user email).
    BlocProvider.of<BroadcastCubit>(context).loadPublicMessages(token);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProfileBloc, ProfileState>(
      listener: (context, state) {
        if (state is ProfileRetrievedState) {
          // Update the UserProvider when profile is retrieved.
          Provider.of<UserProvider>(context, listen: false)
              .updateUser(state.user.data, state.referral?.referralCode ?? '');

          // Now that the user data is updated, safely access the email.
          final userEmail = Provider.of<UserProvider>(context, listen: false)
              .user!
              .user
              .email;
          // Use the stored token and the retrieved email to fetch conversations.
          if (_token != null) {
            BlocProvider.of<ConversationCubit>(context)
                .fetchConversations(_token!, userEmail);
          }
        } else if (state is ProfileErrorState) {
          debugPrint('Profile Error: ${state.message}');
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            "Chats",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          leading: Image.asset("assets/images/logo.png"),
          actions: [
            PopupMenuButton(
              color: Colors.white,
              itemBuilder: (context) => const [
                PopupMenuItem(child: Text("Achive chat")),
                PopupMenuItem(child: Text("Delete chate")),
                PopupMenuItem(child: Text("Block user")),
              ],
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              // Row of chat category cards.
              Row(
                children: [
                  Expanded(
                    child: BlocBuilder<ConversationCubit, ConversationState>(
                      builder: (context, state) {
                        String count = "0";
                        if (state is ConversationStateSuccess) {
                          count = state.conversations.length.toString();
                        }
                        return ChatCategoryCard(
                          label: "private messages",
                          iconData: Icons.message_outlined,
                          showAddIcon: true,
                          bgImage:
                              "assets/images/${selectedIndex == 0 ? 'image9' : 'image13'}.png",
                          onSelect: () => setState(() {
                            selectedIndex = 0;
                          }),
                          value: count,
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: BlocBuilder<BroadcastCubit, BroadcastState>(
                      builder: (context, state) {
                        String count = "0";
                        if (state.status != BroadcastMessagesStatus.loading &&
                            state.messages.isNotEmpty) {
                          count = state.messages.length.toString();
                        }
                        return ChatCategoryCard(
                          label: "public messages",
                          iconData: Icons.message_outlined,
                          showAddIcon: true,
                          bgImage:
                              "assets/images/${selectedIndex == 1 ? 'image5' : 'image11'}.png",
                          onSelect: () => setState(() {
                            selectedIndex = 1;
                          }),
                          value: count,
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                  // Using UserProvider to get the active friends count.
                  Expanded(
                    child: Consumer<UserProvider>(
                      builder: (context, userProvider, child) {
                        String? count = "0";
                        if (userProvider.user != null) {
                          count =
                              userProvider.user!.stickings?.length.toString();
                        }
                        return ChatCategoryCard(
                          label: "active friends",
                          showAddIcon: false,
                          bgImage:
                              "assets/images/${selectedIndex == 2 ? 'image15' : 'image7'}.png",
                          onSelect: () => setState(() {
                            selectedIndex = 2;
                          }),
                          value: count ?? "0",
                        );
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Flexible(child: lists[selectedIndex]),
              const SizedBox(height: 12),
              Image.asset("assets/images/contBanner.png"),
            ],
          ),
        ),
      ),
    );
  }
}
