import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zapzap/features/chat/data/datasources/chat_local_data_source.dart';
import 'package:zapzap/features/chat/data/repositories/chat_repository_impl.dart';
import 'package:zapzap/features/chat/domain/repositories/chat_repository.dart';
import 'package:zapzap/features/chat/domain/usecases/get_contacts.dart';
import 'package:zapzap/features/chat/domain/usecases/get_messages.dart';
import 'package:zapzap/features/chat/domain/usecases/send_message.dart';
import 'package:zapzap/features/chat/domain/usecases/mark_messages_seen.dart';

// ---------------------------------------------------------------------------
// Data Sources
// ---------------------------------------------------------------------------

final chatLocalDataSourceProvider = Provider<ChatLocalDataSource>((ref) {
  return ChatLocalDataSourceImpl();
});

// ---------------------------------------------------------------------------
// Repository
// ---------------------------------------------------------------------------

final chatRepositoryProvider = Provider<ChatRepository>((ref) {
  return ChatRepositoryImpl(
    localDataSource: ref.watch(chatLocalDataSourceProvider),
  );
});

// ---------------------------------------------------------------------------
// Use Cases
// ---------------------------------------------------------------------------

final getContactsUseCaseProvider = Provider<GetContacts>((ref) {
  return GetContacts(ref.watch(chatRepositoryProvider));
});

final getMessagesUseCaseProvider = Provider<GetMessages>((ref) {
  return GetMessages(ref.watch(chatRepositoryProvider));
});

final sendMessageUseCaseProvider = Provider<SendMessage>((ref) {
  return SendMessage(ref.watch(chatRepositoryProvider));
});

final markMessagesSeenUseCaseProvider = Provider<MarkMessagesSeen>((ref) {
  return MarkMessagesSeen(ref.watch(chatRepositoryProvider));
});
