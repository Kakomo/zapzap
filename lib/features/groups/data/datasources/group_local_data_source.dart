import 'package:uuid/uuid.dart';
import 'package:zapzap/core/enums/message_enum.dart';
import 'package:zapzap/features/chat/data/models/message_model.dart';
import 'package:zapzap/features/groups/data/models/group_model.dart';

abstract class GroupLocalDataSource {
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

class GroupLocalDataSourceImpl implements GroupLocalDataSource {
  static const _currentUserId = 'me';
  static const _uuid = Uuid();

  final List<GroupModel> _groups = [];
  final Map<String, List<MessageModel>> _messages = {};

  @override
  Future<List<GroupModel>> getGroups() async {
    _groups.sort((a, b) => b.timeSent.compareTo(a.timeSent));
    return List.unmodifiable(_groups);
  }

  @override
  Future<List<MessageModel>> getGroupMessages(String groupId) async {
    return List.unmodifiable(_messages[groupId] ?? []);
  }

  @override
  Future<void> createGroup({
    required String name,
    required List<String> selectedMembers,
  }) async {
    final groupId = _uuid.v4();
    final group = GroupModel(
      senderId: _currentUserId,
      name: name,
      groupId: groupId,
      lastMessage: 'Grupo criado',
      groupPic: '',
      membersUid: [_currentUserId, ...selectedMembers],
      timeSent: DateTime.now(),
    );
    _groups.add(group);
    _messages[groupId] = [];
  }

  @override
  Future<void> sendGroupMessage({
    required String groupId,
    required String text,
    required MessageEnum type,
    String repliedMessage = '',
    String repliedTo = '',
    MessageEnum repliedMessageType = MessageEnum.text,
  }) async {
    final message = MessageModel(
      senderId: _currentUserId,
      receiverId: groupId,
      text: text,
      type: type,
      timeSent: DateTime.now(),
      messageId: _uuid.v4(),
      isSeen: false,
      repliedMessage: repliedMessage,
      repliedTo: repliedTo,
      repliedMessageType: repliedMessageType,
    );

    _messages.putIfAbsent(groupId, () => []);
    _messages[groupId]!.add(message);

    final groupIndex = _groups.indexWhere((g) => g.groupId == groupId);
    if (groupIndex != -1) {
      final g = _groups[groupIndex];
      _groups[groupIndex] = GroupModel(
        senderId: _currentUserId,
        name: g.name,
        groupId: g.groupId,
        lastMessage: type == MessageEnum.text ? text : 'Midia',
        groupPic: g.groupPic,
        membersUid: g.membersUid,
        timeSent: message.timeSent,
      );
    }
  }
}
