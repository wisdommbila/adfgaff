import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:twogeda/screens/chats/cubit/broadcast/broadcast_cubit.dart';
import '../../pages/broadcast/broadcast.dart';
import '../../widgets/public_messages/public_message_list_tile.dart';

class PublicMessagesList extends StatefulWidget {
  const PublicMessagesList({super.key});

  @override
  State<PublicMessagesList> createState() => _PublicMessagesListState();
}

class _PublicMessagesListState extends State<PublicMessagesList> {
  List<int> selectedMessages = [];

  @override
  void initState() {
    // No need to trigger fetch here since ChatHome already loads messages.
    super.initState();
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
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                // Wrap the unread count container in a BlocBuilder.
                BlocBuilder<BroadcastCubit, BroadcastState>(
                  builder: (context, state) {
                    int unreadCount = 0;
                    // Only count messages when they have been successfully loaded.
                    if (state.status != BroadcastMessagesStatus.loading) {
                      unreadCount =
                          state.messages.where((msg) => !msg.read).length;
                    }
                    return Container(
                      height: 30,
                      width: 30,
                      decoration: BoxDecoration(
                        border: Border.all(),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Center(child: Text(unreadCount.toString())),
                    );
                  },
                ),
                const SizedBox(width: 6),
                const Text(
                  "Unread Messages",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(14.0),
            child: GestureDetector(
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => const BroadcastPage()),
              ),
              child: Container(
                height: 70,
                width: double.maxFinite,
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: Colors.grey.withOpacity(0.4)),
                  borderRadius: BorderRadius.circular(15),
                ),
                padding: const EdgeInsets.all(10),
                child: Row(
                  children: [
                    Icon(
                      Icons.speaker_phone,
                      size: 40,
                      color: Theme.of(context).primaryColor,
                    ),
                    const Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Create public message",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        Text(
                          "send message to everyone on 2GEDA",
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),
          ),
          Flexible(
            child: BlocBuilder<BroadcastCubit, BroadcastState>(
              builder: (context, state) {
                if (state.status == BroadcastMessagesStatus.loading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (state.status == BroadcastMessagesStatus.error ||
                    state.messages.isEmpty) {
                  return const Center(
                      child: Text("No public messages available"));
                }
                var data = state.messages;
                // Sort messages so that the newest ones appear at the top.
                data.sort((a, b) => a.createdAt.isBefore(b.createdAt) ? 1 : 0);
                return SingleChildScrollView(
                  child: Column(
                    children: data
                        .map((message) =>
                            PublicMessageListTile(message: message))
                        .toList(),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
