import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:zapzap/core/utils/colors.dart';
import 'package:zapzap/core/widgets/loader.dart';
import 'package:zapzap/features/chat/presentation/screens/mobile_chat_screen.dart';
import 'package:zapzap/features/groups/presentation/notifiers/groups_notifier.dart';
import 'package:zapzap/features/groups/presentation/screens/create_group_screen.dart';

class GroupsList extends ConsumerWidget {
  const GroupsList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final groupsAsync = ref.watch(groupsNotifierProvider);

    return groupsAsync.when(
      loading: () => const Loader(),
      error: (error, _) => Center(
        child: Text(
          error.toString(),
          style: const TextStyle(color: greyColor),
        ),
      ),
      data: (groups) {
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
                    Navigator.pushNamed(
                        context, CreateGroupScreen.routeName);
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
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(color: Colors.grey),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      leading: const CircleAvatar(
                        backgroundColor: greyColor,
                        radius: 30,
                        child: Icon(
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
      },
    );
  }
}
