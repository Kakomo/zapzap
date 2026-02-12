import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:zapzap/controllers/chat_controller.dart';
import 'package:zapzap/controllers/theme_controller.dart';
import 'package:zapzap/utils/colors.dart';
import 'package:zapzap/utils/enums/message_enum.dart';
import 'package:zapzap/views/widgets/message_reply_preview.dart';

class BottomChatField extends StatefulWidget {
  final String contactId;
  final String contactName;

  const BottomChatField({
    super.key,
    required this.contactId,
    required this.contactName,
  });

  @override
  State<BottomChatField> createState() => _BottomChatFieldState();
}

class _BottomChatFieldState extends State<BottomChatField> {
  final _messageController = TextEditingController();
  bool _showSendButton = false;

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  void _sendTextMessage() {
    if (!_showSendButton) return;

    context.read<ChatController>().sendMessage(
          contactId: widget.contactId,
          contactName: widget.contactName,
          text: _messageController.text.trim(),
          type: MessageEnum.text,
        );

    setState(() {
      _messageController.clear();
      _showSendButton = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final chatCtrl = context.watch<ChatController>();
    final messageReply = chatCtrl.currentReply;
    final isShowingReply = messageReply != null;
    final appTheme = context.watch<ThemeController>().theme;

    return Column(
      children: [
        if (isShowingReply) const MessageReplyPreview(),
        Row(
          children: [
            Expanded(
              child: Container(
                margin: const EdgeInsets.only(left: 6, bottom: 8),
                decoration: BoxDecoration(
                  color: appTheme.chatBarColor,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.emoji_emotions, color: greyColor),
                    ),
                    Expanded(
                      child: TextField(
                        controller: _messageController,
                        onChanged: (val) {
                          setState(() {
                            _showSendButton = val.trim().isNotEmpty;
                          });
                        },
                        onSubmitted: (_) => _sendTextMessage(),
                        decoration: const InputDecoration(
                          hintText: 'Mensagem',
                          border: InputBorder.none,
                          contentPadding:
                              EdgeInsets.symmetric(horizontal: 5, vertical: 10),
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.attach_file, color: greyColor),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.camera_alt, color: greyColor),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 8, right: 4, left: 4),
              child: CircleAvatar(
                radius: 25,
                backgroundColor: appTheme.primaryColor,
                child: GestureDetector(
                  onTap: _sendTextMessage,
                  child: Icon(
                    _showSendButton ? Icons.send : Icons.mic,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
