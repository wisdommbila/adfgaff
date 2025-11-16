import 'package:flutter/material.dart';
import 'package:twogeda/screens/chats/models/contact.dart';
import 'package:api/models/user/profile_info.dart';
import 'package:twogeda/screens/chats/pages/messaging/messaging.dart';

class ActiveFriendsListTile extends StatelessWidget {
  final ProfileInfo profileInfo;
  const ActiveFriendsListTile({
    Key? key,
    required this.profileInfo,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Convert ProfileInfo to a Contact instance.
    final contact = Contact(
      id: profileInfo.id,
      username: profileInfo.username ??
          "${profileInfo.firstName} ${profileInfo.lastName}",
      email: profileInfo.email,
      isVerified: profileInfo.isVerified,
    );
    return GestureDetector(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => MessagingPage(
            contact: contact,
            conversation: null, // For a new conversation
          ),
        ),
      ),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Container(
              height: 30,
              width: 30,
              decoration: BoxDecoration(
                color: Theme.of(context).primaryColor,
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Center(
                child: Icon(
                  Icons.person,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  profileInfo.username ??
                      "${profileInfo.firstName} ${profileInfo.lastName}",
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                // Additional details can be added here if needed.
              ],
            ),
          ),
        ],
      ),
    );
  }
}
