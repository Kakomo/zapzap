import 'package:zapzap/core/enums/message_enum.dart';
import 'package:zapzap/features/chat/data/models/chat_contact_model.dart';
import 'package:zapzap/features/chat/data/models/message_model.dart';

/// Interface para acesso remoto (Firebase Firestore).
/// Sera implementada quando Firebase for reativado.
abstract class ChatRemoteDataSource {
  String get currentUserId;
  Future<List<ChatContactModel>> getContacts();
  Future<List<MessageModel>> getMessages(String contactId);
  Future<void> sendMessage({
    required String contactId,
    required String contactName,
    required String text,
    required MessageEnum type,
    String repliedMessage,
    String repliedTo,
    MessageEnum repliedMessageType,
  });
  Future<void> markMessagesSeen(String contactId);
}

// TODO: Implementar ChatRemoteDataSourceImpl quando Firebase for reativado
// class ChatRemoteDataSourceImpl implements ChatRemoteDataSource {
//   final FirebaseFirestore firestore;
//   final FirebaseAuth auth;
//   ...
// }
