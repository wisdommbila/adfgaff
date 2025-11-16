// messaging_page.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import '../../bloc/chat_bloc.dart';
import '../../bloc/chat_event.dart';
import '../../bloc/chat_states.dart';
import '../../models/conversation_model.dart';

class MessagingPage extends StatefulWidget {
  final int conversationId;
  final User otherUser; // The person you're chatting with
  final int currentUserId;

  const MessagingPage({
    Key? key,
    required this.conversationId,
    required this.otherUser,
    required this.currentUserId,
  }) : super(key: key);

  @override
  State<MessagingPage> createState() => _MessagingPageState();
}

class _MessagingPageState extends State<MessagingPage> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final ImagePicker _imagePicker = ImagePicker();

  bool _isTyping = false;
  String? _replyToMessageId;
  ChatMessage? _replyToMessage;
  File? _selectedAttachment;
  String? _attachmentType;

  @override
  void initState() {
    super.initState();
    _loadConversationHistory();
    _setupScrollListener();
    _markMessagesAsSeen();
  }

  void _setupScrollListener() {
    _scrollController.addListener(() {
      // Load more messages when scrolled to top
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        _loadMoreMessages();
      }
    });
  }

  void _loadConversationHistory() {
    context.read<ChatBloc>().add(
      LoadConversationHistoryEvent(
        conversationId: widget.conversationId,
        limit: 50,
      ),
    );
  }

  void _loadMoreMessages() {
    final chatBloc = context.read<ChatBloc>();
    final state = chatBloc.state;

    if (state is ChatConnectedState) {
      final messages = state.getMessagesForConversation(widget.conversationId);
      if (messages.isNotEmpty) {
        // Use oldest message ID as cursor for pagination
        final oldestMessageId = messages.last.id;
        chatBloc.add(
          LoadConversationHistoryEvent(
            conversationId: widget.conversationId,
            limit: 20,
            cursor: oldestMessageId.toString(),
          ),
        );
      }
    }
  }

  void _markMessagesAsSeen() {
    final chatBloc = context.read<ChatBloc>();
    final state = chatBloc.state;

    if (state is ChatConnectedState) {
      final messages = state.getMessagesForConversation(widget.conversationId);
      final unseenMessageIds = messages
          .where((msg) => msg.sender.id != widget.currentUserId)
          .where((msg) => !msg.messageStatus.any((status) =>
      status.user.id == widget.currentUserId &&
          status.status == 'read'))
          .map((msg) => msg.id)
          .toList();

      if (unseenMessageIds.isNotEmpty) {
        chatBloc.add(
          MarkMessagesSeenEvent(
              conversationId: widget.conversationId,
              messageIds: unseenMessageIds),
        );
      }
    }
  }

  void _sendMessage() {
    final text = _messageController.text.trim();
    if (text.isEmpty && _selectedAttachment == null) return;

    final chatBloc = context.read<ChatBloc>();

    if (_selectedAttachment != null) {
      // Send message with attachment
      chatBloc.add(
        SendMessageEvent(
          conversationId: widget.conversationId,
          text: text,
          attachment: _selectedAttachment!.path,
          // You may need to upload first
          mediaType: _attachmentType,
          replyTo:
          _replyToMessageId != null ? int.parse(_replyToMessageId!) : null,
        ),
      );
    } else {
      // Send text message
      chatBloc.add(
        SendMessageEvent(
          conversationId: widget.conversationId,
          text: text,
          replyTo:
          _replyToMessageId != null ? int.parse(_replyToMessageId!) : null,
        ),
      );
    }

    // Clear input
    _messageController.clear();
    _clearReply();
    _clearAttachment();

    // Scroll to bottom
    _scrollToBottom();
  }

  void _onTypingChanged(String text) {
    final chatBloc = context.read<ChatBloc>();

    if (text.isNotEmpty && !_isTyping) {
      _isTyping = true;
      chatBloc.add(StartTypingEvent(widget.conversationId));
    } else if (text.isEmpty && _isTyping) {
      _isTyping = false;
      chatBloc.add(StopTypingEvent(widget.conversationId));
    }
  }

  void _selectReply(ChatMessage message) {
    setState(() {
      _replyToMessageId = message.id.toString();
      _replyToMessage = message;
    });
  }

  void _clearReply() {
    setState(() {
      _replyToMessageId = null;
      _replyToMessage = null;
    });
  }

  void _selectAttachment() async {
    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(Icons.photo),
              title: Text('Photo'),
              onTap: () => _pickImage(ImageSource.gallery),
            ),
            ListTile(
              leading: Icon(Icons.camera_alt),
              title: Text('Camera'),
              onTap: () => _pickImage(ImageSource.camera),
            ),
            ListTile(
              leading: Icon(Icons.insert_drive_file),
              title: Text('Document'),
              onTap: () => _pickDocument(),
            ),
          ],
        ),
      ),
    );
  }

  void _pickImage(ImageSource source) async {
    Navigator.pop(context);
    final XFile? image = await _imagePicker.pickImage(source: source);
    if (image != null) {
      setState(() {
        _selectedAttachment = File(image.path);
        _attachmentType = 'image';
      });
    }
  }

  void _pickDocument() async {
    Navigator.pop(context);
    // Implement document picker
    // You might want to use file_picker package
  }

  void _clearAttachment() {
    setState(() {
      _selectedAttachment = null;
      _attachmentType = null;
    });
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          0.0,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();

    // Stop typing when leaving page
    if (_isTyping) {
      context.read<ChatBloc>().add(StopTypingEvent(widget.conversationId));
    }

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundImage: widget.otherUser.profile?.profilePicture != null
                  ? NetworkImage(widget.otherUser.profile!.profilePicture!)
                  : null,
              child: widget.otherUser.profile?.profilePicture == null
                  ? Text(widget.otherUser.initials)
                  : null,
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.otherUser.displayName,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  BlocBuilder<ChatBloc, ChatState>(
                    builder: (context, state) {
                      if (state is ChatConnectedState) {
                        final typingUsers = state.getTypingUsersForConversation(
                            widget.conversationId);
                        final isOtherUserTyping = typingUsers
                            .any((user) => user.id == widget.otherUser.id);
                        final isOnline =
                        state.isUserOnline(widget.otherUser.id);

                        if (isOtherUserTyping) {
                          return Text(
                            'typing...',
                            style: TextStyle(fontSize: 12, color: Colors.green),
                          );
                        } else {
                          return Text(
                            isOnline ? 'online' : 'offline',
                            style: TextStyle(
                              fontSize: 12,
                              color: isOnline ? Colors.green : Colors.grey,
                            ),
                          );
                        }
                      }
                      return SizedBox.shrink();
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.videocam),
            onPressed: () {
              // Implement video call
            },
          ),
          IconButton(
            icon: Icon(Icons.call),
            onPressed: () {
              // Implement voice call
            },
          ),
          PopupMenuButton(
            itemBuilder: (context) => [
              PopupMenuItem(
                child: Text('View Profile'),
                value: 'profile',
              ),
              PopupMenuItem(
                child: Text('Media & Files'),
                value: 'media',
              ),
              PopupMenuItem(
                child: Text('Clear Chat'),
                value: 'clear',
              ),
            ],
            onSelected: (value) {
              // Handle menu actions
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Reply Preview
          if (_replyToMessage != null)
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(12),
              color: Colors.grey[100],
              child: Row(
                children: [
                  Container(
                    width: 4,
                    height: 40,
                    color: Colors.blue,
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Replying to ${_replyToMessage!.sender.id == widget.currentUserId ? 'You' : widget.otherUser.displayName}',
                          style: TextStyle(fontSize: 12, color: Colors.blue),
                        ),
                        Text(
                          _replyToMessage!.text,
                          style: TextStyle(fontSize: 14),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.close, size: 20),
                    onPressed: _clearReply,
                  ),
                ],
              ),
            ),

          // Attachment Preview
          if (_selectedAttachment != null)
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(12),
              color: Colors.blue[50],
              child: Row(
                children: [
                  if (_attachmentType == 'image')
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        image: DecorationImage(
                          image: FileImage(_selectedAttachment!),
                          fit: BoxFit.cover,
                        ),
                      ),
                    )
                  else
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: Colors.grey[300],
                      ),
                      child: Icon(Icons.insert_drive_file),
                    ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      _selectedAttachment!.path.split('/').last,
                      style: TextStyle(fontSize: 14),
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.close, size: 20),
                    onPressed: _clearAttachment,
                  ),
                ],
              ),
            ),

          // Messages List
          Expanded(
            child: BlocBuilder<ChatBloc, ChatState>(
              builder: (context, state) {
                if (state is ChatLoadingState) {
                  return Center(child: CircularProgressIndicator());
                }

                if (state is ChatConnectedState) {
                  final messages =
                  state.getMessagesForConversation(widget.conversationId);

                  if (messages.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.chat_bubble_outline,
                              size: 64, color: Colors.grey),
                          SizedBox(height: 16),
                          Text(
                            'Start a conversation with ${widget.otherUser.displayName}',
                            style: TextStyle(fontSize: 16, color: Colors.grey),
                          ),
                        ],
                      ),
                    );
                  }

                  return ListView.builder(
                    controller: _scrollController,
                    reverse: true,
                    // Start from bottom
                    padding: EdgeInsets.all(16),
                    itemCount: messages.length,
                    itemBuilder: (context, index) {
                      final message = messages[index];
                      final isMe = message.sender.id == widget.currentUserId;
                      final showAvatar = index == 0 ||
                          messages[index - 1].sender.id != message.sender.id;

                      return MessageBubble(
                        message: message,
                        isMe: isMe,
                        otherUser: widget.otherUser,
                        showAvatar: showAvatar,
                        onReply: () => _selectReply(message),
                      );
                    },
                  );
                }

                return Center(
                  child: Text('Unable to load messages'),
                );
              },
            ),
          ),

          // Message Input
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 4,
                  offset: Offset(0, -2),
                ),
              ],
            ),
            child: Row(
              children: [
                IconButton(
                  icon: Icon(Icons.attach_file),
                  onPressed: _selectAttachment,
                ),
                Expanded(
                  child: TextField(
                    controller: _messageController,
                    onChanged: _onTypingChanged,
                    decoration: InputDecoration(
                      hintText: 'Type a message...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: Colors.grey[100],
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                    ),
                    maxLines: null,
                    textCapitalization: TextCapitalization.sentences,
                  ),
                ),
                SizedBox(width: 8),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    icon: Icon(Icons.send, color: Colors.white),
                    onPressed: _sendMessage,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Custom Message Bubble Widget
class MessageBubble extends StatelessWidget {
  final ChatMessage message;
  final bool isMe;
  final User otherUser;
  final bool showAvatar;
  final VoidCallback onReply;

  const MessageBubble({
    Key? key,
    required this.message,
    required this.isMe,
    required this.otherUser,
    required this.showAvatar,
    required this.onReply,
  }) : super(key: key);

  String _formatTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays > 0) {
      return '${dateTime.day}/${dateTime.month}';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m ago';
    } else {
      return 'Just now';
    }
  }

  Widget _buildDeliveryStatus() {
    switch (message.deliveryStatus) {
      case 'sent':
        return Icon(Icons.check, color: Colors.grey, size: 16);
      case 'delivered':
        return Icon(Icons.done_all, color: Colors.grey, size: 16);
      case 'read':
        return Icon(Icons.done_all, color: Colors.blue, size: 16);
      default:
        return Icon(Icons.schedule, color: Colors.grey, size: 16);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        top: showAvatar ? 8 : 2,
        bottom: 2,
      ),
      child: Row(
        mainAxisAlignment:
        isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!isMe && showAvatar)
            CircleAvatar(
              radius: 16,
              backgroundImage: otherUser.profile?.profilePicture != null
                  ? NetworkImage(otherUser.profile!.profilePicture!)
                  : null,
              child: otherUser.profile?.profilePicture == null
                  ? Text(otherUser.initials, style: TextStyle(fontSize: 12))
                  : null,
            )
          else if (!isMe)
            SizedBox(width: 32),
          SizedBox(width: 8),
          Flexible(
            child: GestureDetector(
              onLongPress: () {
                showModalBottomSheet(
                  context: context,
                  builder: (context) => SafeArea(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ListTile(
                          leading: Icon(Icons.reply),
                          title: Text('Reply'),
                          onTap: () {
                            Navigator.pop(context);
                            onReply();
                          },
                        ),
                        if (isMe)
                          ListTile(
                            leading: Icon(Icons.delete),
                            title: Text('Delete'),
                            onTap: () {
                              Navigator.pop(context);
                              // Implement delete message
                            },
                          ),
                        ListTile(
                          leading: Icon(Icons.copy),
                          title: Text('Copy'),
                          onTap: () {
                            Navigator.pop(context);
                            // Implement copy message
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
              child: Container(
                constraints: BoxConstraints(
                  maxWidth: MediaQuery.of(context).size.width * 0.75,
                ),
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: isMe ? Colors.blue : Colors.grey[200],
                  borderRadius: BorderRadius.circular(18).copyWith(
                    bottomLeft: Radius.circular(isMe ? 18 : 4),
                    bottomRight: Radius.circular(isMe ? 4 : 18),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Reply to message
                    if (message.replyTo != null)
                      Container(
                        padding: EdgeInsets.only(bottom: 8),
                        child: Container(
                          padding: EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: isMe ? Colors.blue[300] : Colors.grey[300],
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            'Replying to message',
                            // You'd fetch the actual reply message
                            style: TextStyle(
                              fontSize: 12,
                              color: isMe ? Colors.white70 : Colors.black54,
                            ),
                          ),
                        ),
                      ),

                    // Message text
                    if (message.text.isNotEmpty)
                      Text(
                        message.text,
                        style: TextStyle(
                          color: isMe ? Colors.white : Colors.black87,
                          fontSize: 16,
                        ),
                      ),

                    // Attachment
                    if (message.attachment != null ||
                        message.attachmentUrl != null)
                      Padding(
                        padding: EdgeInsets.only(
                            top: message.text.isNotEmpty ? 8 : 0),
                        child: message.messageType == 'image'
                            ? ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            message.attachmentUrl ?? message.attachment!,
                            width: 200,
                            fit: BoxFit.cover,
                          ),
                        )
                            : Container(
                          padding: EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: isMe
                                ? Colors.blue[300]
                                : Colors.grey[300],
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.insert_drive_file,
                                color:
                                isMe ? Colors.white : Colors.black54,
                              ),
                              SizedBox(width: 8),
                              Text(
                                message.attachmentName ??
                                    'File attachment',
                                style: TextStyle(
                                  color: isMe
                                      ? Colors.white
                                      : Colors.black87,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                    // Time and delivery status
                    Padding(
                      padding: EdgeInsets.only(top: 4),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            _formatTime(message.createdAt),
                            style: TextStyle(
                              fontSize: 12,
                              color: isMe ? Colors.white70 : Colors.black54,
                            ),
                          ),
                          if (isMe) ...[
                            SizedBox(width: 4),
                            _buildDeliveryStatus(),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(width: 8),
          if (isMe && showAvatar) SizedBox(width: 32),
        ],
      ),
    );
  }
}