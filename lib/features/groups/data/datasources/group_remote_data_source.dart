import 'package:zapzap/core/enums/message_enum.dart';
import 'package:zapzap/features/chat/data/models/message_model.dart';
import 'package:zapzap/features/groups/data/models/group_model.dart';

/// Interface para acesso remoto (Firebase Firestore).
/// Sera implementada quando Firebase for reativado.
abstract class GroupRemoteDataSource {
  Future<List<GroupModel>> getGroups();
  Future<List<MessageModel>> getGroupMessages(String groupId);
  Future<void> createGroup({
    required String name,
    required List<String> selectedMembers,
  });
  Future<void> sendGroupMessage({
    required String groupId,
    required String text,
    required MessageEnum type,
    String repliedMessage,
    String repliedTo,
    MessageEnum repliedMessageType,
  });
}

// TODO: Implementar GroupRemoteDataSourceImpl quando Firebase for reativado
