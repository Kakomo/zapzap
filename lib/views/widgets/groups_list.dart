import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:zapzap/contracts/groups_list_contract.dart';
import 'package:zapzap/presenters/groups_list_presenter.dart';
import 'package:zapzap/models/group.dart';
import 'package:zapzap/core/utils/colors.dart';
import 'package:zapzap/views/screens/create_group_screen.dart';
import 'package:zapzap/features/chat/presentation/screens/mobile_chat_screen.dart';

class GroupsList extends StatefulWidget {
  const GroupsList({super.key});

  @override
  State<GroupsList> createState() => _GroupsListState();
}

class _GroupsListState extends State<GroupsList>
    implements GroupsListViewContract {
  late final GroupsListPresenter _presenter;
  List<Group> _groups = [];

  @override
  void initState() {
    super.initState();
    _presenter = GroupsListPresenter(this);
    _presenter.loadGroups();
  }

  @override
  void showGroups(List<Group> groups) {
    setState(() => _groups = groups);
  }

  @override
  void navigateToChat(String name, String groupId) {
    Navigator.pushNamed(
      context,
      MobileChatScreen.routeName,
      arguments: {'name': name, 'uid': groupId, 'isGroup': true},
    );
  }

  @override
  void navigateToCreateGroup() {
    Navigator.pushNamed(context, CreateGroupScreen.routeName);
  }

  @override
  Widget build(BuildContext context) {
    if (_groups.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.group_outlined, size: 64, color: greyColor),
            const SizedBox(height: 16),
            Text(
              'Nenhum grupo criado.',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: greyColor,
                  ),
            ),
            const SizedBox(height: 12),
            TextButton.icon(
              onPressed: navigateToCreateGroup,
              icon: const Icon(Icons.add),
              label: const Text('Criar grupo'),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      itemCount: _groups.length,
      itemBuilder: (context, index) {
        final group = _groups[index];
        return Column(
          children: [
            InkWell(
              onTap: () => navigateToChat(group.name, group.groupId),
              child: Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: ListTile(
                  title: Text(
                    group.name,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 6.0),
                    child: Text(
                      group.lastMessage,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Colors.grey,
                          ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  leading: CircleAvatar(
                    backgroundColor: greyColor,
                    radius: 30,
                    child: const Icon(
                      Icons.group,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                  trailing: Text(
                    DateFormat.Hm().format(group.timeSent),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: greyColor,
                        ),
                  ),
                ),
              ),
            ),
            const Divider(color: dividerColor, indent: 85),
          ],
        );
      },
    );
  }
}
