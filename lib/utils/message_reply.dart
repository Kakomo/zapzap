import 'package:zapzap/core/enums/message_enum.dart';

class MessageReply {
  final String message;
  final bool isMe;
  final MessageEnum messageEnum;

  const MessageReply({
    required this.message,
    required this.isMe,
    required this.messageEnum,
  });
}
