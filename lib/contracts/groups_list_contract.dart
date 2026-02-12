import 'package:zapzap/models/group.dart';

abstract class GroupsListViewContract {
  void showGroups(List<Group> groups);
  void navigateToChat(String name, String groupId);
  void navigateToCreateGroup();
}
