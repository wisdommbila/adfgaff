import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:twogeda/screens/chats/models/message.dart';
import 'package:twogeda/screens/chats/pages/broadcast/broadcast.dart';

class PublicMessageListTile extends StatefulWidget {
  final ChatMessage message;

  const PublicMessageListTile({
    required this.message,
    super.key,
  });

  @override
  State<PublicMessageListTile> createState() => PublicMessageListTileState();
}

class PublicMessageListTileState extends State<PublicMessageListTile> {
  bool isSelected = false;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => BroadcastPage(message: widget.message),
        ),
      ),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                color: Theme.of(context).primaryColor,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Center(
                child: Icon(
                  Icons.speaker_phone,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          Flexible(
            child: Text(
              widget.message.text,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: SizedBox(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    DateFormat().add_jm().format(widget.message.createdAt),
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
