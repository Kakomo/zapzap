import 'package:flutter/foundation.dart';
import 'package:zapzap/utils/enums/message_enum.dart';
import 'package:zapzap/models/repositories/group_repository.dart';
import 'package:zapzap/models/group.dart';
import 'package:zapzap/models/message.dart';

class GroupController extends ChangeNotifier {
  final GroupRepository _repo = GroupRepository();

  List<Group> get groups => _repo.getGroups();

  List<Message> getGroupMessages(String groupId) =>
      _repo.getGroupMessages(groupId);

  void createGroup({required String name, required List<String> members}) {
    _repo.createGroup(name: name, selectedMembers: members);
    notifyListeners();
  }

  void sendGroupMessage({
    required String groupId,
    required String text,
    required MessageEnum type,
    String repliedMessage = '',
    String repliedTo = '',
    MessageEnum repliedMessageType = MessageEnum.text,
  }) {
    _repo.sendGroupMessage(
      groupId: groupId,
      text: text,
      type: type,
      repliedMessage: repliedMessage,
      repliedTo: repliedTo,
      repliedMessageType: repliedMessageType,
    );
    notifyListeners();
  }
}
