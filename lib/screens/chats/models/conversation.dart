import 'package:twogeda/screens/chats/models/contact.dart';
import 'package:twogeda/screens/chats/models/message.dart';

class Conversation {
  int id;
  List<ChatMessage> messages;
  List<Contact> participants; // typically just the "other" user

  Conversation({
    required this.id,
    required this.messages,
    required this.participants,
  });

  /// Group a list of ChatMessages by the "other user's" email
  /// so that all messages with the same partner become a single Conversation.
  static List<Conversation> groupFromMessages(
    List<ChatMessage> messages,
    String mainUserEmail,
  ) {
    // key = partnerEmail -> list of messages
    Map<String, List<ChatMessage>> groups = {};

    for (var msg in messages) {
      // Filter out the main user to discover the "other" user.
      final partner = msg.participants!.firstWhere(
          (p) => p.email != mainUserEmail,
          orElse: () => msg.participants!.first);

      // Group by that partner’s email
      groups.putIfAbsent(partner.email, () => []).add(msg);
    }

    List<Conversation> conversations = [];
    groups.forEach((partnerEmail, msgs) {
      // Sort messages by time so that oldest is first
      msgs.sort((a, b) => a.createdAt.compareTo(b.createdAt));

      // You can pick the ID of the latest message as the conversation ID,
      // or any unique approach you want.
      int convId = msgs.last.id ?? 0;
      // The partner for this conversation
      final partner = msgs.first.participants!.firstWhere(
          (p) => p.email != mainUserEmail,
          orElse: () => msgs.first.participants!.first);

      conversations.add(
        Conversation(id: convId, messages: msgs, participants: [partner]),
      );
    });

    return conversations;
  }
}
