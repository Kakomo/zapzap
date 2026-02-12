import 'package:flutter/material.dart';
import 'package:zapzap/core/theme/app_theme_model.dart';
import 'package:zapzap/core/utils/colors.dart';
import 'package:zapzap/core/utils/message_reply.dart';
import 'package:zapzap/features/chat/presentation/widgets/message_reply_preview.dart';

class BottomChatField extends StatefulWidget {
  final MessageReply? messageReply;
  final AppThemeModel appTheme;
  final TextEditingController messageController;
  final ValueChanged<String> onSend;
  final VoidCallback onCancelReply;

  const BottomChatField({
    super.key,
    required this.messageReply,
    required this.appTheme,
    required this.messageController,
    required this.onSend,
    required this.onCancelReply,
  });

  @override
  State<BottomChatField> createState() => _BottomChatFieldState();
}

class _BottomChatFieldState extends State<BottomChatField> {
  bool _showSendButton = false;

  void _sendTextMessage() {
    if (!_showSendButton) return;
    widget.onSend(widget.messageController.text.trim());
    setState(() => _showSendButton = false);
  }

  @override
  Widget build(BuildContext context) {
    final isShowingReply = widget.messageReply != null;

    return Column(
      children: [
        if (isShowingReply)
          MessageReplyPreview(
            messageReply: widget.messageReply!,
            onCancelReply: widget.onCancelReply,
          ),
        Row(
          children: [
            Expanded(
              child: Container(
                margin: const EdgeInsets.only(left: 6, bottom: 8),
                decoration: BoxDecoration(
                  color: widget.appTheme.chatBarColor,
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
                        controller: widget.messageController,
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
                backgroundColor: widget.appTheme.primaryColor,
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
