import 'package:flutter/material.dart';
import 'package:zapzap/contracts/mobile_chat_contract.dart';
import 'package:zapzap/presenters/mobile_chat_presenter.dart';
import 'package:zapzap/core/theme/app_theme_model.dart';
import 'package:zapzap/models/message.dart';
import 'package:zapzap/services/theme_service.dart';
import 'package:zapzap/core/utils/colors.dart';
import 'package:zapzap/core/enums/message_enum.dart';
import 'package:zapzap/core/utils/message_reply.dart';
import 'package:zapzap/core/utils/mock_profile_pics.dart';
import 'package:zapzap/core/widgets/profile_avatar.dart';
import 'package:zapzap/views/widgets/bottom_chat_field.dart';
import 'package:zapzap/views/widgets/chat_list.dart';

class MobileChatScreen extends StatefulWidget {
  static const routeName = '/mobile-chat';

  final String name;
  final String uid;

  const MobileChatScreen({
    super.key,
    required this.name,
    required this.uid,
  });

  @override
  State<MobileChatScreen> createState() => _MobileChatScreenState();
}

class _MobileChatScreenState extends State<MobileChatScreen>
    implements MobileChatViewContract {
  late final MobileChatPresenter _presenter;
  List<Message> _messages = [];
  MessageReply? _currentReply;
  final _messageController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _presenter = MobileChatPresenter(this);
    _presenter.loadMessages(widget.uid);
  }

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  @override
  void showMessages(List<Message> messages) {
    setState(() => _messages = messages);
  }

  @override
  void showReplyPreview(MessageReply reply) {
    setState(() => _currentReply = reply);
  }

  @override
  void clearReplyPreview() {
    setState(() => _currentReply = null);
  }

  @override
  void clearTextField() {
    _messageController.clear();
  }

  @override
  Widget build(BuildContext context) {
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
      body: ValueListenableBuilder<AppThemeModel>(
        valueListenable: ThemeService.instance.theme,
        builder: (context, appTheme, _) {
          return Column(
            children: [
              Expanded(
                child: ChatList(
                  messages: _messages,
                  currentUserId: _presenter.currentUserId,
                  appTheme: appTheme,
                  onSwipeReply: (reply) => _presenter.setReply(reply),
                  onMessagesDisplayed: () {
                    _presenter.markSeen(widget.uid);
                  },
                ),
              ),
              BottomChatField(
                messageReply: _currentReply,
                appTheme: appTheme,
                messageController: _messageController,
                onSend: (text) {
                  _presenter.sendMessage(
                    contactId: widget.uid,
                    contactName: widget.name,
                    text: text,
                    type: MessageEnum.text,
                  );
                },
                onCancelReply: () => _presenter.clearReply(),
              ),
            ],
          );
        },
      ),
    );
  }
}
