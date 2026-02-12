import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zapzap/common/enums/message_enum.dart';
import 'package:zapzap/features/chat/repositories/chat_repository.dart';
import 'package:zapzap/models/chat_contact.dart';
import 'package:zapzap/models/message.dart';

// Notifier para a lista de contatos/conversas
class ContactsNotifier extends StateNotifier<List<ChatContact>> {
  final ChatRepository _repo;

  ContactsNotifier(this._repo) : super(_repo.getContacts());

  void refresh() {
    state = _repo.getContacts();
  }
}

// Notifier para mensagens de uma conversa
class MessagesNotifier extends StateNotifier<List<Message>> {
  final ChatRepository _repo;
  final String contactId;

  MessagesNotifier(this._repo, this.contactId)
      : super(_repo.getMessages(contactId));

  void refresh() {
    state = _repo.getMessages(contactId);
  }

  void sendMessage({
    required String contactName,
    required String text,
    required MessageEnum type,
    String repliedMessage = '',
    String repliedTo = '',
    MessageEnum repliedMessageType = MessageEnum.text,
  }) {
    _repo.sendMessage(
      contactId: contactId,
      contactName: contactName,
      text: text,
      type: type,
      repliedMessage: repliedMessage,
      repliedTo: repliedTo,
      repliedMessageType: repliedMessageType,
    );
    state = _repo.getMessages(contactId);
  }

  void markSeen() {
    _repo.markMessagesSeen(contactId);
    state = _repo.getMessages(contactId);
  }
}

final contactsProvider =
    StateNotifierProvider<ContactsNotifier, List<ChatContact>>((ref) {
  final repo = ref.watch(chatRepositoryProvider);
  return ContactsNotifier(repo);
});

final messagesProvider = StateNotifierProvider.family<MessagesNotifier,
    List<Message>, String>((ref, contactId) {
  final repo = ref.watch(chatRepositoryProvider);
  return MessagesNotifier(repo, contactId);
});
