import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zapzap/common/enums/message_enum.dart';
import 'package:zapzap/features/group/repository/group_repository.dart';
import 'package:zapzap/models/group.dart';
import 'package:zapzap/models/message.dart';

class GroupsNotifier extends StateNotifier<List<Group>> {
  final GroupRepository _repo;

  GroupsNotifier(this._repo) : super(_repo.getGroups());

  void createGroup({required String name, required List<String> members}) {
    _repo.createGroup(name: name, selectedMembers: members);
    state = _repo.getGroups();
  }

  void refresh() {
    state = _repo.getGroups();
  }
}

class GroupMessagesNotifier extends StateNotifier<List<Message>> {
  final GroupRepository _repo;
  final String groupId;

  GroupMessagesNotifier(this._repo, this.groupId)
      : super(_repo.getGroupMessages(groupId));

  void sendMessage({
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
    state = _repo.getGroupMessages(groupId);
  }

  void refresh() {
    state = _repo.getGroupMessages(groupId);
  }
}

final groupsProvider =
    StateNotifierProvider<GroupsNotifier, List<Group>>((ref) {
  final repo = ref.watch(groupRepositoryProvider);
  return GroupsNotifier(repo);
});

final groupMessagesProvider = StateNotifierProvider.family<
    GroupMessagesNotifier, List<Message>, String>((ref, groupId) {
  final repo = ref.watch(groupRepositoryProvider);
  return GroupMessagesNotifier(repo, groupId);
});
