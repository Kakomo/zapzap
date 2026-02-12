import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:intl/intl.dart';
import 'package:zapzap/core/theme/app_theme_model.dart';
import 'package:zapzap/core/utils/message_reply.dart';
import 'package:zapzap/features/chat/domain/entities/message_entity.dart';
import 'package:zapzap/features/chat/presentation/widgets/my_message_card.dart';
import 'package:zapzap/features/chat/presentation/widgets/sender_message_card.dart';

class ChatList extends StatefulWidget {
  final List<MessageEntity> messages;
  final String currentUserId;
  final AppThemeModel appTheme;
  final ValueChanged<MessageReply> onSwipeReply;
  final VoidCallback onMessagesDisplayed;

  const ChatList({
    super.key,
    required this.messages,
    required this.currentUserId,
    required this.appTheme,
    required this.onSwipeReply,
    required this.onMessagesDisplayed,
  });

  @override
  State<ChatList> createState() => _ChatListState();
}

class _ChatListState extends State<ChatList> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      widget.onMessagesDisplayed();
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
        );
      }
    });

    return ListView.builder(
      controller: _scrollController,
      itemCount: widget.messages.length,
      itemBuilder: (context, index) {
        final message = widget.messages[index];
        final time = DateFormat.Hm().format(message.timeSent);

        if (message.senderId == widget.currentUserId) {
          return MyMessageCard(
            message: message.text,
            date: time,
            type: message.type,
            repliedText: message.repliedMessage,
            username: message.repliedTo,
            repliedMessageType: message.repliedMessageType,
            isSeen: message.isSeen,
            appTheme: widget.appTheme,
            onLeftSwipe: () {
              widget.onSwipeReply(MessageReply(
                message: message.text,
                isMe: true,
                messageEnum: message.type,
              ));
            },
          );
        }
        return SenderMessageCard(
          message: message.text,
          date: time,
          type: message.type,
          repliedText: message.repliedMessage,
          username: message.repliedTo,
          repliedMessageType: message.repliedMessageType,
          appTheme: widget.appTheme,
          onRightSwipe: () {
            widget.onSwipeReply(MessageReply(
              message: message.text,
              isMe: false,
              messageEnum: message.type,
            ));
          },
        );
      },
    );
  }
}
