import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:zapzap/common/enums/message_enum.dart';
import 'package:zapzap/models/group.dart';
import 'package:zapzap/models/message.dart';

const _uuid = Uuid();
const _currentUserId = 'me';

class GroupRepository {
  final List<Group> _groups = [];
  final Map<String, List<Message>> _messages = {};

  List<Group> getGroups() {
    _groups.sort((a, b) => b.timeSent.compareTo(a.timeSent));
    return List.unmodifiable(_groups);
  }

  List<Message> getGroupMessages(String groupId) {
    return List.unmodifiable(_messages[groupId] ?? []);
  }

  void createGroup({
    required String name,
    required List<String> selectedMembers,
  }) {
    final groupId = _uuid.v4();
    final group = Group(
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

  void sendGroupMessage({
    required String groupId,
    required String text,
    required MessageEnum type,
    String repliedMessage = '',
    String repliedTo = '',
    MessageEnum repliedMessageType = MessageEnum.text,
  }) {
    final message = Message(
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
      _groups[groupIndex] = Group(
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

final groupRepositoryProvider = Provider((ref) => GroupRepository());
