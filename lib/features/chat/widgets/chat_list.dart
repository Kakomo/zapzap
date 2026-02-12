import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:zapzap/common/providers/message_reply_provider.dart';
import 'package:zapzap/features/chat/controller/chat_controller.dart';
import 'package:zapzap/features/chat/repositories/chat_repository.dart';
import 'package:zapzap/features/chat/widgets/my_message_card.dart';
import 'package:zapzap/features/chat/widgets/sender_message_card.dart';
import 'package:zapzap/features/theme/controller/theme_controller.dart';

class ChatList extends ConsumerStatefulWidget {
  final String contactId;

  const ChatList({super.key, required this.contactId});

  @override
  ConsumerState<ChatList> createState() => _ChatListState();
}

class _ChatListState extends ConsumerState<ChatList> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final messages = ref.watch(messagesProvider(widget.contactId));
    final appTheme = ref.watch(themeControllerProvider);
    final currentUserId = ref.read(chatRepositoryProvider).currentUserId;

    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      ref.read(messagesProvider(widget.contactId).notifier).markSeen();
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
              ref.read(messageReplyProvider.notifier).state = MessageReply(
                message: message.text,
                isMe: true,
                messageEnum: message.type,
              );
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
            ref.read(messageReplyProvider.notifier).state = MessageReply(
              message: message.text,
              isMe: false,
              messageEnum: message.type,
            );
          },
        );
      },
    );
  }
}
