import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zapzap/core/enums/message_enum.dart';
import 'package:zapzap/core/theme/theme_provider.dart';
import 'package:zapzap/core/utils/colors.dart';
import 'package:zapzap/core/utils/mock_profile_pics.dart';
import 'package:zapzap/core/widgets/loader.dart';
import 'package:zapzap/core/widgets/profile_avatar.dart';
import 'package:zapzap/features/chat/presentation/notifiers/chat_notifier.dart';
import 'package:zapzap/features/chat/presentation/widgets/bottom_chat_field.dart';
import 'package:zapzap/features/chat/presentation/widgets/chat_list.dart';

class MobileChatScreen extends ConsumerStatefulWidget {
  static const routeName = '/mobile-chat';

  final String name;
  final String uid;

  const MobileChatScreen({
    super.key,
    required this.name,
    required this.uid,
  });

  @override
  ConsumerState<MobileChatScreen> createState() => _MobileChatScreenState();
}

class _MobileChatScreenState extends ConsumerState<MobileChatScreen> {
  final _messageController = TextEditingController();

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final chatState = ref.watch(chatNotifierProvider(widget.uid));
    final chatNotifier = ref.read(chatNotifierProvider(widget.uid).notifier);
    final appTheme = ref.watch(themeProvider);

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            ProfileAvatar(
              imageUrl: mockProfilePics[widget.uid],
              name: widget.name,
              radius: 18,
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.name,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                Text(
                  'online',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: greyColor,
                      ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.video_call),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.call),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.more_vert),
          ),
        ],
      ),
      body: chatState.isLoading
          ? const Loader()
          : Column(
              children: [
                Expanded(
                  child: ChatList(
                    messages: chatState.messages,
                    currentUserId: chatNotifier.currentUserId,
                    appTheme: appTheme,
                    onSwipeReply: (reply) => chatNotifier.setReply(reply),
                    onMessagesDisplayed: () => chatNotifier.markSeen(),
                  ),
                ),
                BottomChatField(
                  messageReply: chatState.currentReply,
                  appTheme: appTheme,
                  messageController: _messageController,
                  onSend: (text) {
                    chatNotifier.sendTextMessage(
                      contactName: widget.name,
                      text: text,
                      type: MessageEnum.text,
                    );
                    _messageController.clear();
                  },
                  onCancelReply: () => chatNotifier.clearReply(),
                ),
              ],
            ),
    );
  }
}
