// conversation_models.dart
import 'package:equatable/equatable.dart';

// Main Conversation List Response
class ConversationListResponse extends Equatable {
  final String type;
  final List<Conversation> conversations;

  const ConversationListResponse({
    required this.type,
    required this.conversations,
  });

  factory ConversationListResponse.fromJson(Map<String, dynamic> json) {
    return ConversationListResponse(
      type: json['type'] ?? '',
      conversations: (json['conversations'] as List<dynamic>?)
          ?.map((e) => Conversation.fromJson(e as Map<String, dynamic>))
          .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'conversations': conversations.map((e) => e.toJson()).toList(),
    };
  }

  @override
  List<Object?> get props => [type, conversations];
}

// Conversation Model
class Conversation extends Equatable {
  final int id;
  final List<User> participants;
  final String messageType;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime lastMessageAt;
  final ChatMessage? lastMessage;
  final int unreadCount;
  final List<User> typingUsers;
  final MembershipInfo? membershipInfo;

  const Conversation({
    required this.id,
    required this.participants,
    required this.messageType,
    required this.createdAt,
    required this.updatedAt,
    required this.lastMessageAt,
    this.lastMessage,
    required this.unreadCount,
    required this.typingUsers,
    this.membershipInfo,
  });

  factory Conversation.fromJson(Map<String, dynamic> json) {
    return Conversation(
      id: json['id'] ?? 0,
      participants: (json['participants'] as List<dynamic>?)
          ?.map((e) => User.fromJson(e as Map<String, dynamic>))
          .toList() ??
          [],
      messageType: json['message_type'] ?? '',
      createdAt: DateTime.tryParse(json['created_at'] ?? '') ?? DateTime.now(),
      updatedAt: DateTime.tryParse(json['updated_at'] ?? '') ?? DateTime.now(),
      lastMessageAt: DateTime.tryParse(json['last_message_at'] ?? '') ?? DateTime.now(),
      lastMessage: json['last_message'] != null
          ? ChatMessage.fromJson(json['last_message'])
          : null,
      unreadCount: json['unread_count'] ?? 0,
      typingUsers: (json['typing_users'] as List<dynamic>?)
          ?.map((e) => User.fromJson(e as Map<String, dynamic>))
          .toList() ??
          [],
      membershipInfo: json['membership_info'] != null
          ? MembershipInfo.fromJson(json['membership_info'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'participants': participants.map((e) => e.toJson()).toList(),
      'message_type': messageType,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
      'last_message_at': lastMessageAt.toIso8601String(),
      'last_message': lastMessage?.toJson(),
      'unread_count': unreadCount,
      'typing_users': typingUsers.map((e) => e.toJson()).toList(),
      'membership_info': membershipInfo?.toJson(),
    };
  }

  @override
  List<Object?> get props => [
    id,
    participants,
    messageType,
    createdAt,
    updatedAt,
    lastMessageAt,
    lastMessage,
    unreadCount,
    typingUsers,
    membershipInfo,
  ];
}

// User Model
class User extends Equatable {
  final int id;
  final String username;
  final String phoneNumber;
  final String email;
  final String? referredCode;
  final bool isVerified;
  final String? firstName;
  final String? lastName;
  final UserProfile? profile;

  const User({
    required this.id,
    required this.username,
    required this.phoneNumber,
    required this.email,
    this.referredCode,
    required this.isVerified,
    this.firstName,
    this.lastName,
    this.profile,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? 0,
      username: json['username'] ?? '',
      phoneNumber: json['phone_number'] ?? '',
      email: json['email'] ?? '',
      referredCode: json['reffered_code'], // Note: typo in API
      isVerified: json['is_verified'] ?? false,
      firstName: json['first_name'],
      lastName: json['last_name'],
      profile: json['profile'] != null
          ? UserProfile.fromJson(json['profile'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'phone_number': phoneNumber,
      'email': email,
      'reffered_code': referredCode, // Keep typo for API compatibility
      'is_verified': isVerified,
      'first_name': firstName,
      'last_name': lastName,
      'profile': profile?.toJson(),
    };
  }

  // Helper methods
  String get displayName {
    if (firstName != null && lastName != null) {
      return "$firstName $lastName";
    }
    if (firstName != null) return firstName!;
    return username;
  }

  String get initials {
    String result = "";
    if (firstName != null && firstName!.isNotEmpty) {
      result += firstName![0].toUpperCase();
    }
    if (lastName != null && lastName!.isNotEmpty) {
      result += lastName![0].toUpperCase();
    }
    return result.isEmpty ? username.substring(0, 1).toUpperCase() : result;
  }

  @override
  List<Object?> get props => [
    id,
    username,
    phoneNumber,
    email,
    referredCode,
    isVerified,
    firstName,
    lastName,
    profile,
  ];
}

// User Profile Model
class UserProfile extends Equatable {
  final String? profilePicture;
  final String? coverImage;
  final String? profileImage;
  final bool alreadyStick;
  final bool alreadySticking;

  const UserProfile({
    this.profilePicture,
    this.coverImage,
    this.profileImage,
    required this.alreadyStick,
    required this.alreadySticking,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      profilePicture: json['profile_picture'],
      coverImage: json['cover_image'],
      profileImage: json['profile_image'],
      alreadyStick: json['already_stick'] ?? false,
      alreadySticking: json['already_sticking'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'profile_picture': profilePicture,
      'cover_image': coverImage,
      'profile_image': profileImage,
      'already_stick': alreadyStick,
      'already_sticking': alreadySticking,
    };
  }

  @override
  List<Object?> get props => [
    profilePicture,
    coverImage,
    profileImage,
    alreadyStick,
    alreadySticking,
  ];
}

// Chat Message Model
class ChatMessage extends Equatable {
  final int id;
  final int conversation;
  final User sender;
  final List<User> receiver;
  final String text;
  final String messageType;
  final String? attachment;
  final String? attachmentName;
  final int? attachmentSize;
  final String? attachmentUrl;
  final int? replyTo;
  final ChatMessage? replyToMessage;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String deliveryStatus;
  final List<MessageStatus> messageStatus;
  final bool isSeenByUser;
  final Map<String, DeliveryInfo> deliveryInfo;
  final bool isDeleted;

  const ChatMessage({
    required this.id,
    required this.conversation,
    required this.sender,
    required this.receiver,
    required this.text,
    required this.messageType,
    this.attachment,
    this.attachmentName,
    this.attachmentSize,
    this.attachmentUrl,
    this.replyTo,
    this.replyToMessage,
    required this.createdAt,
    required this.updatedAt,
    required this.deliveryStatus,
    required this.messageStatus,
    required this.isSeenByUser,
    required this.deliveryInfo,
    required this.isDeleted,
  });

  factory ChatMessage.fromJson(Map<String, dynamic> json) {
    return ChatMessage(
      id: json['id'] ?? 0,
      conversation: json['conversation'] ?? 0,
      sender: User.fromJson(json['sender'] ?? {}),
      receiver: (json['receiver'] as List<dynamic>?)
          ?.map((e) => User.fromJson(e as Map<String, dynamic>))
          .toList() ??
          [],
      text: json['text'] ?? '',
      messageType: json['message_type'] ?? '',
      attachment: json['attachment'],
      attachmentName: json['attachment_name'],
      attachmentSize: json['attachment_size'],
      attachmentUrl: json['attachment_url'],
      replyTo: json['reply_to'],
      replyToMessage: json['reply_to_message'] != null
          ? ChatMessage.fromJson(json['reply_to_message'])
          : null,
      createdAt: DateTime.tryParse(json['created_at'] ?? '') ?? DateTime.now(),
      updatedAt: DateTime.tryParse(json['updated_at'] ?? '') ?? DateTime.now(),
      deliveryStatus: json['delivery_status'] ?? '',
      messageStatus: (json['message_status'] as List<dynamic>?)
          ?.map((e) => MessageStatus.fromJson(e as Map<String, dynamic>))
          .toList() ??
          [],
      isSeenByUser: json['is_seen_by_user'] ?? false,
      deliveryInfo: (json['delivery_info'] as Map<String, dynamic>?)?.map(
            (key, value) => MapEntry(
          key,
          DeliveryInfo.fromJson(value as Map<String, dynamic>),
        ),
      ) ??
          {},
      isDeleted: json['is_deleted'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'conversation': conversation,
      'sender': sender.toJson(),
      'receiver': receiver.map((e) => e.toJson()).toList(),
      'text': text,
      'message_type': messageType,
      'attachment': attachment,
      'attachment_name': attachmentName,
      'attachment_size': attachmentSize,
      'attachment_url': attachmentUrl,
      'reply_to': replyTo,
      'reply_to_message': replyToMessage?.toJson(),
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
      'delivery_status': deliveryStatus,
      'message_status': messageStatus.map((e) => e.toJson()).toList(),
      'is_seen_by_user': isSeenByUser,
      'delivery_info': deliveryInfo.map((key, value) => MapEntry(key, value.toJson())),
      'is_deleted': isDeleted,
    };
  }

  @override
  List<Object?> get props => [
    id,
    conversation,
    sender,
    receiver,
    text,
    messageType,
    attachment,
    attachmentName,
    attachmentSize,
    attachmentUrl,
    replyTo,
    replyToMessage,
    createdAt,
    updatedAt,
    deliveryStatus,
    messageStatus,
    isSeenByUser,
    deliveryInfo,
    isDeleted,
  ];
}

// Message Status Model
class MessageStatus extends Equatable {
  final User user;
  final String status;
  final DateTime timestamp;

  const MessageStatus({
    required this.user,
    required this.status,
    required this.timestamp,
  });

  factory MessageStatus.fromJson(Map<String, dynamic> json) {
    return MessageStatus(
      user: User.fromJson(json['user'] ?? {}),
      status: json['status'] ?? '',
      timestamp: DateTime.tryParse(json['timestamp'] ?? '') ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user': user.toJson(),
      'status': status,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  @override
  List<Object?> get props => [user, status, timestamp];
}

// Delivery Info Model
class DeliveryInfo extends Equatable {
  final String user;
  final String status;
  final DateTime timestamp;

  const DeliveryInfo({
    required this.user,
    required this.status,
    required this.timestamp,
  });

  factory DeliveryInfo.fromJson(Map<String, dynamic> json) {
    return DeliveryInfo(
      user: json['user'] ?? '',
      status: json['status'] ?? '',
      timestamp: DateTime.tryParse(json['timestamp'] ?? '') ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user': user,
      'status': status,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  @override
  List<Object?> get props => [user, status, timestamp];
}

// Membership Info Model (placeholder for group chats)
class MembershipInfo extends Equatable {
  // Add properties based on your group chat requirements
  final String? role;
  final DateTime? joinedAt;

  const MembershipInfo({
    this.role,
    this.joinedAt,
  });

  factory MembershipInfo.fromJson(Map<String, dynamic> json) {
    return MembershipInfo(
      role: json['role'],
      joinedAt: json['joined_at'] != null
          ? DateTime.tryParse(json['joined_at'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'role': role,
      'joined_at': joinedAt?.toIso8601String(),
    };
  }

  @override
  List<Object?> get props => [role, joinedAt];
}

// Typing Indicator Model
class TypingIndicator extends Equatable {
  final int conversationId;
  final User user;
  final bool isTyping;

  const TypingIndicator({
    required this.conversationId,
    required this.user,
    required this.isTyping,
  });

  factory TypingIndicator.fromJson(Map<String, dynamic> json) {
    return TypingIndicator(
      conversationId: json['conversation_id'] ?? 0,
      user: User.fromJson(json['user'] ?? {}),
      isTyping: json['is_typing'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'conversation_id': conversationId,
      'user': user.toJson(),
      'is_typing': isTyping,
    };
  }

  @override
  List<Object?> get props => [conversationId, user, isTyping];
}

// User Status Model
class UserStatus extends Equatable {
  final User user;
  final String status; // "online", "offline", "away", etc.
  final DateTime? lastSeen;

  const UserStatus({
    required this.user,
    required this.status,
    this.lastSeen,
  });

  factory UserStatus.fromJson(Map<String, dynamic> json) {
    return UserStatus(
      user: User.fromJson(json['user'] ?? {}),
      status: json['status'] ?? 'offline',
      lastSeen: json['last_seen'] != null
          ? DateTime.tryParse(json['last_seen'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user': user.toJson(),
      'status': status,
      'last_seen': lastSeen?.toIso8601String(),
    };
  }

  @override
  List<Object?> get props => [user, status, lastSeen];
}
