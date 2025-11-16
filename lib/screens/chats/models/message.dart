import 'package:twogeda/screens/chats/models/contact.dart';

enum MessageStatus {
  SENT,
  READ;
}

class ChatMessage {
  int? id;
  int? sender;
  List<Contact>? participants;
  String text;
  bool read;
  DateTime createdAt;

  ChatMessage({
    this.id,
    this.sender,
    this.participants,
    required this.text,
    required this.read,
    required this.createdAt,
  });

  factory ChatMessage.fromMap(Map<String, dynamic> data) => ChatMessage(
        id: data['id'],
        sender: data['sender'],
        participants: (data['participants'] as List)
            .map((e) => Contact.fromMap(e as Map<String, dynamic>))
            .toList(),
        text: data['text'],
        read: data['read'],
        createdAt: DateTime.parse(data['created_at']),
      );

  Map<String, dynamic> toMap() => {
        "id": id,
        "sender": sender,
        "participants": participants,
        "text": text,
        "read": read,
        "created_at": createdAt.toString(),
      };
}
