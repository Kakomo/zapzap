import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zapzap/core/enums/message_enum.dart';
import 'package:zapzap/core/utils/message_reply.dart';
import 'package:zapzap/features/chat/domain/entities/message_entity.dart';
import 'package:zapzap/features/chat/domain/usecases/get_messages.dart';
import 'package:zapzap/features/chat/domain/usecases/send_message.dart';
import 'package:zapzap/features/chat/domain/usecases/mark_messages_seen.dart';
import 'package:zapzap/features/chat/presentation/providers/chat_providers.dart';

// ---------------------------------------------------------------------------
// State
// ---------------------------------------------------------------------------

class ChatState {
  final List<MessageEntity> messages;
  final MessageReply? currentReply;
  final bool isLoading;
  final String? error;

  const ChatState({
    this.messages = const [],
    this.currentReply,
    this.isLoading = false,
    this.error,
  });

  ChatState copyWith({
    List<MessageEntity>? messages,
    MessageReply? currentReply,
    bool clearReply = false,
    bool? isLoading,
    String? error,
  }) {
    return ChatState(
      messages: messages ?? this.messages,
      currentReply: clearReply ? null : (currentReply ?? this.currentReply),
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

// ---------------------------------------------------------------------------
// Provider (family — um notifier por contactId)
// ---------------------------------------------------------------------------

final chatNotifierProvider =
    StateNotifierProvider.family<ChatNotifier, ChatState, String>(
  (ref, contactId) => ChatNotifier(
    contactId: contactId,
    getMessages: ref.watch(getMessagesUseCaseProvider),
    sendMessage: ref.watch(sendMessageUseCaseProvider),
    markMessagesSeen: ref.watch(markMessagesSeenUseCaseProvider),
    currentUserId: ref.watch(chatRepositoryProvider).currentUserId,
  ),
);

// ---------------------------------------------------------------------------
// Notifier
// ---------------------------------------------------------------------------

class ChatNotifier extends StateNotifier<ChatState> {
  final String contactId;
  final GetMessages _getMessages;
  final SendMessage _sendMessage;
  final MarkMessagesSeen _markMessagesSeen;
  final String currentUserId;

  ChatNotifier({
    required this.contactId,
    required GetMessages getMessages,
    required SendMessage sendMessage,
    required MarkMessagesSeen markMessagesSeen,
    required this.currentUserId,
  })  : _getMessages = getMessages,
        _sendMessage = sendMessage,
        _markMessagesSeen = markMessagesSeen,
        super(const ChatState(isLoading: true)) {
    loadMessages();
  }

  Future<void> loadMessages() async {
    state = state.copyWith(isLoading: true);
    final result =
        await _getMessages(GetMessagesParams(contactId: contactId));
    result.fold(
      (failure) =>
          state = state.copyWith(error: failure.message, isLoading: false),
      (messages) =>
          state = state.copyWith(messages: messages, isLoading: false),
    );
  }

  Future<void> sendTextMessage({
    required String contactName,
    required String text,
    required MessageEnum type,
  }) async {
    await _sendMessage(SendMessageParams(
      contactId: contactId,
      contactName: contactName,
      text: text,
      type: type,
      repliedMessage: state.currentReply?.message ?? '',
      repliedTo: state.currentReply == null
          ? ''
          : state.currentReply!.isMe
              ? 'Eu'
              : contactName,
      repliedMessageType:
          state.currentReply?.messageEnum ?? MessageEnum.text,
    ));
    state = state.copyWith(clearReply: true);
    await loadMessages();
  }

  void setReply(MessageReply reply) {
    state = state.copyWith(currentReply: reply);
  }

  void clearReply() {
    state = state.copyWith(clearReply: true);
  }

  Future<void> markSeen() async {
    await _markMessagesSeen(
        MarkMessagesSeenParams(contactId: contactId));
  }
}
