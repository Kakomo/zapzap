import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:zapzap/controllers/group_controller.dart';
import 'package:zapzap/utils/colors.dart';
import 'package:zapzap/views/screens/create_group_screen.dart';
import 'package:zapzap/views/screens/mobile_chat_screen.dart';

class GroupsList extends StatelessWidget {
  const GroupsList({super.key});

  @override
  Widget build(BuildContext context) {
    final groups = context.watch<GroupController>().groups;

    if (groups.isEmpty) {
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
              onPressed: () {
                Navigator.pushNamed(context, CreateGroupScreen.routeName);
              },
              icon: const Icon(Icons.add),
              label: const Text('Criar grupo'),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      itemCount: groups.length,
      itemBuilder: (context, index) {
        final group = groups[index];
        return Column(
          children: [
            InkWell(
              onTap: () {
                Navigator.pushNamed(
                  context,
                  MobileChatScreen.routeName,
                  arguments: {
                    'name': group.name,
                    'uid': group.groupId,
                    'isGroup': true,
                  },
                );
              },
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
