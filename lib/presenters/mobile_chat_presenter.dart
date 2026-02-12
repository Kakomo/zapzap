import 'package:zapzap/contracts/mobile_chat_contract.dart';
import 'package:zapzap/models/repositories/chat_repository.dart';
import 'package:zapzap/core/utils/message_reply.dart';
import 'package:zapzap/core/enums/message_enum.dart';

class MobileChatPresenter {
  final MobileChatViewContract _view;
  final ChatRepository _repo = ChatRepository.instance;

  MessageReply? _currentReply;
  MessageReply? get currentReply => _currentReply;

  String get currentUserId => _repo.currentUserId;

  MobileChatPresenter(this._view);

  void loadMessages(String contactId) {
    _view.showMessages(_repo.getMessages(contactId));
  }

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
    _view.clearReplyPreview();
    _view.clearTextField();
    loadMessages(contactId);
  }

  void setReply(MessageReply reply) {
    _currentReply = reply;
    _view.showReplyPreview(reply);
  }

  void clearReply() {
    _currentReply = null;
    _view.clearReplyPreview();
  }

  void markSeen(String contactId) {
    _repo.markMessagesSeen(contactId);
  }
}
