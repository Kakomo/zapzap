import 'package:flutter/material.dart';
import 'package:zapzap/core/utils/message_reply.dart';
import 'package:zapzap/features/chat/presentation/widgets/display_text_image_gif.dart';

class MessageReplyPreview extends StatelessWidget {
  final MessageReply messageReply;
  final VoidCallback onCancelReply;

  const MessageReplyPreview({
    super.key,
    required this.messageReply,
    required this.onCancelReply,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 350,
      padding: const EdgeInsets.all(8),
      decoration: const BoxDecoration(
        color: Colors.black26,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(12),
          topRight: Radius.circular(12),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  messageReply.isMe ? 'Eu' : 'Contato',
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
              ),
              GestureDetector(
                onTap: onCancelReply,
                child: const Icon(Icons.close, size: 16),
              ),
            ],
          ),
          const SizedBox(height: 8),
          DisplayTextImageGIF(
            message: messageReply.message,
            type: messageReply.messageEnum,
          ),
        ],
      ),
    );
  }
}
