import 'package:zapzap/models/message.dart';
import 'package:zapzap/core/utils/message_reply.dart';

abstract class MobileChatViewContract {
  void showMessages(List<Message> messages);
  void showReplyPreview(MessageReply reply);
  void clearReplyPreview();
  void clearTextField();
}
