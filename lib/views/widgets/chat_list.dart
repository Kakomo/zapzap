import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:zapzap/controllers/chat_controller.dart';
import 'package:zapzap/controllers/theme_controller.dart';
import 'package:zapzap/views/widgets/my_message_card.dart';
import 'package:zapzap/views/widgets/sender_message_card.dart';

class ChatList extends StatefulWidget {
  final String contactId;

  const ChatList({super.key, required this.contactId});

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
    final chatCtrl = context.watch<ChatController>();
    final messages = chatCtrl.getMessages(widget.contactId);
    final appTheme = context.watch<ThemeController>().theme;
    final currentUserId = chatCtrl.currentUserId;

    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<ChatController>().markSeen(widget.contactId);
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
      itemCount: messages.length,
      itemBuilder: (context, index) {
        final message = messages[index];
        final time = DateFormat.Hm().format(message.timeSent);

        if (message.senderId == currentUserId) {
          return MyMessageCard(
            message: message.text,
            date: time,
            type: message.type,
            repliedText: message.repliedMessage,
            username: message.repliedTo,
            repliedMessageType: message.repliedMessageType,
            isSeen: message.isSeen,
            appTheme: appTheme,
            onLeftSwipe: () {
              context.read<ChatController>().setReply(MessageReply(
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
          appTheme: appTheme,
          onRightSwipe: () {
            context.read<ChatController>().setReply(MessageReply(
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
