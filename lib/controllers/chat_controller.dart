import 'package:flutter/foundation.dart';
import 'package:zapzap/utils/enums/message_enum.dart';
import 'package:zapzap/models/repositories/chat_repository.dart';
import 'package:zapzap/models/chat_contact.dart';
import 'package:zapzap/models/message.dart';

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

class ChatController extends ChangeNotifier {
  final ChatRepository _repo = ChatRepository();

  MessageReply? _currentReply;
  MessageReply? get currentReply => _currentReply;

  String get currentUserId => _repo.currentUserId;
  List<ChatContact> get contacts => _repo.getContacts();

  List<Message> getMessages(String contactId) =>
      _repo.getMessages(contactId);

  void sendMessage({
    required String contactId,
    required String contactName,
    required String text,
    required MessageEnum type,
  }) {
    _repo.sendMessage(
      contactId: contactId,
      contactName: contactName,
      text: text,
      type: type,
      repliedMessage: _currentReply?.message ?? '',
      repliedTo: _currentReply == null
          ? ''
          : _currentReply!.isMe
              ? 'Eu'
              : contactName,
      repliedMessageType: _currentReply?.messageEnum ?? MessageEnum.text,
    );
    _currentReply = null;
    notifyListeners();
  }

  void setReply(MessageReply? reply) {
    _currentReply = reply;
    notifyListeners();
  }

  void clearReply() {
    _currentReply = null;
    notifyListeners();
  }

  void markSeen(String contactId) {
    _repo.markMessagesSeen(contactId);
    notifyListeners();
  }
}
