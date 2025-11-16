import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:intl/intl.dart';
import 'package:twogeda/screens/chats/models/conversation.dart';
import 'package:twogeda/screens/chats/pages/messaging/messaging.dart';

class PrivateMessageListTile extends StatefulWidget {
  final Conversation conversation;
  final Function(bool)? onSelectChange;
  const PrivateMessageListTile({
    this.onSelectChange,
    required this.conversation,
    super.key,
  });

  @override
  State<PrivateMessageListTile> createState() => _PrivateMessageListTileState();
}

class _PrivateMessageListTileState extends State<PrivateMessageListTile> {
  @override
  Widget build(BuildContext context) {
    // The single "other" user
    final partner = widget.conversation.participants.isNotEmpty
        ? widget.conversation.participants.first
        : null;

    final lastMessage = widget.conversation.messages.isNotEmpty
        ? widget.conversation.messages.last
        : null;

    return GestureDetector(
      onTap: () {
        if (partner != null) {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => MessagingPage(
                contact: partner,
                conversation: widget.conversation,
              ),
            ),
          );
        }
      },
      child: Slidable(
        endActionPane: ActionPane(
          extentRatio: 2 / 5,
          motion: const ScrollMotion(),
          children: [
            // example actions...
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Container(
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Icon(
                      Icons.archive,
                      color: Colors.white,
                    ),
                  ),
                  const Text("Archive")
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Container(
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  const Text("Delete")
                ],
              ),
            ),
          ],
        ),
        child: Row(
          children: [
            // partner profile pic or placeholder
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                height: 40,
                width: 40,
                decoration: BoxDecoration(
                  image: const DecorationImage(
                    fit: BoxFit.fill,
                    image: AssetImage("assets/images/success.png"),
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Center(
                  child: Icon(Icons.person),
                ),
              ),
            ),
            // name + last message
            if (partner != null && lastMessage != null) ...[
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      partner.username,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      lastMessage.text,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
              // message time + unread badge
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      DateFormat.jm().format(lastMessage.createdAt),
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                    if (!lastMessage.read)
                      Container(
                        padding: const EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: Theme.of(context).primaryColor,
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: const Text(
                          "1",
                          style: TextStyle(
                            color: Colors.white,
                          ),
                        ),
                      )
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
