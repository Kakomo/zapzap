import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zapzap/common/enums/message_enum.dart';
import 'package:zapzap/common/providers/message_reply_provider.dart';
import 'package:zapzap/common/utils/colors.dart';
import 'package:zapzap/features/chat/controller/chat_controller.dart';
import 'package:zapzap/features/chat/widgets/message_reply_preview.dart';
import 'package:zapzap/features/theme/controller/theme_controller.dart';

class BottomChatField extends ConsumerStatefulWidget {
  final String contactId;
  final String contactName;

  const BottomChatField({
    super.key,
    required this.contactId,
    required this.contactName,
  });

  @override
  ConsumerState<BottomChatField> createState() => _BottomChatFieldState();
}

class _BottomChatFieldState extends ConsumerState<BottomChatField> {
  final _messageController = TextEditingController();
  bool _showSendButton = false;

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  void _sendTextMessage() {
    if (!_showSendButton) return;

    final messageReply = ref.read(messageReplyProvider);

    ref.read(messagesProvider(widget.contactId).notifier).sendMessage(
          contactName: widget.contactName,
          text: _messageController.text.trim(),
          type: MessageEnum.text,
          repliedMessage: messageReply?.message ?? '',
          repliedTo: messageReply == null
              ? ''
              : messageReply.isMe
                  ? 'Eu'
                  : widget.contactName,
          repliedMessageType: messageReply?.messageEnum ?? MessageEnum.text,
        );

    // Atualizar lista de contatos
    ref.read(contactsProvider.notifier).refresh();

    setState(() {
      _messageController.clear();
      _showSendButton = false;
    });

    ref.read(messageReplyProvider.notifier).state = null;
  }

  @override
  Widget build(BuildContext context) {
    final messageReply = ref.watch(messageReplyProvider);
    final isShowingReply = messageReply != null;
    final appTheme = ref.watch(themeControllerProvider);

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
                      onPressed: () {
                        // TODO: Emoji picker
                      },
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
                      onPressed: () {
                        // TODO: Anexar arquivo
                      },
                      icon: const Icon(Icons.attach_file, color: greyColor),
                    ),
                    IconButton(
                      onPressed: () {
                        // TODO: Camera
                      },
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
